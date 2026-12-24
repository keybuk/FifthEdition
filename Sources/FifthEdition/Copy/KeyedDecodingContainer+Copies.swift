//
//  KeyedDecodingContainer+Copies.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension KeyedDecodingContainer {
    /// Decodes an array of content, in which some may be copies of others.
    /// - Parameters:
    ///   - type: Type of the content.
    ///   - key: Key of the array.
    ///   - configuration: Configuration that holds templates, and the parents from other files, or `nil` to leave out
    ///     the copies whose parents aren't in the array, and those that apply templates.
    /// - Returns: The content in order, or an empty array when the key is absent.
    /// - Throws: ``UnresolvedCopiesError`` when there is a configuration, and a parent is in neither it nor the array,
    ///   or a template isn't in it; and `DecodingError` when the data is not valid, a copy leads back to itself, or
    ///   can't make a change.
    func decodeCopies<Content: CopyDecodable>(
        _: Content.Type,
        forKey key: Key,
        configuration: CopyDecodingConfiguration<Content>?,
    ) throws -> [Content] {
        let (elements, unresolved) = try decodeCopyElements(Content.self, forKey: key, configuration: configuration)
        if configuration != nil, unresolved != UnresolvedCopiesError() {
            throw unresolved
        }
        return elements.map(\.content)
    }

    /// Decodes an array of content, in which some may be copies of others, each followed by its versions.
    /// - Parameters:
    ///   - type: Type of the content.
    ///   - key: Key of the array.
    ///   - configuration: Configuration that holds templates, and the parents from other files, or `nil` to leave out
    ///     the copies whose parents aren't in the array, and the copies and versions that apply templates.
    /// - Returns: The content in order, or an empty array when the key is absent.
    /// - Throws: ``UnresolvedCopiesError`` when there is a configuration, and a parent is in neither it nor the array,
    ///   or a template isn't in it; and `DecodingError` when the data is not valid, a copy leads back to itself, or
    ///   can't make a change.
    func decodeCopiesAndVersions<Content: VersionDecodable>(
        _: Content.Type,
        forKey key: Key,
        configuration: CopyDecodingConfiguration<Content>?,
    ) throws -> [Content] {
        let copies = try decodeCopyElements(Content.self, forKey: key, configuration: configuration)
        var unresolved = copies.unresolved
        let contents = try copies.elements.flatMap { content, decoder in
            try [content] + content.decodeVersions(
                from: decoder,
                templates: configuration?.templates ?? [:],
                unresolved: &unresolved,
            )
        }
        if configuration != nil, unresolved != UnresolvedCopiesError() {
            throw unresolved
        }
        return contents
    }

    /// Decodes an array of content, in which some may be copies of others, keeping the decoder of each.
    /// - Parameters:
    ///   - type: Type of the content.
    ///   - key: Key of the array.
    ///   - configuration: Configuration that holds templates, and the parents from other files.
    /// - Returns: The content in order, with the decoder of each, and an error that lists what is missing.
    /// - Throws: `DecodingError` when the data is not valid, a copy leads back to itself, or can't make a change.
    func decodeCopyElements<Content: CopyDecodable>(
        _: Content.Type,
        forKey key: Key,
        configuration: CopyDecodingConfiguration<Content>?,
    ) throws -> (elements: [(content: Content, decoder: any Decoder)], unresolved: UnresolvedCopiesError) {
        guard contains(key) else { return ([], UnresolvedCopiesError()) }

        // Read the identity and parent of each first, keeping its decoder to decode it once its parent is known.
        var container = try nestedUnkeyedContainer(forKey: key)
        var elements: [CopyElement<Content>] = []
        while !container.isAtEnd {
            try elements.append(CopyElement(decoder: container.superDecoder()))
        }

        var resolver = CopyResolver(elements: elements, configuration: configuration ?? CopyDecodingConfiguration())
        let copies: [(content: Content, decoder: any Decoder)] = try elements.indices.compactMap { index in
            guard let content = try resolver.content(at: index) else { return nil }
            return (content, elements[index].decoder)
        }
        return (copies, resolver.unresolved)
    }
}

/// Content in an array, read only as far as its identity and the parent it copies.
private struct CopyElement<Content: CopyDecodable> {
    /// Coding keys that content of every type shares.
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case copy = "_copy"
    }

    /// Instructions for copying the parent, when the content is a copy.
    let copy: Copy<Content>?

    /// Decoder for the content.
    let decoder: any Decoder

    /// Identity of the content.
    let uid: UID

    /// Reads the identity and parent of content.
    /// - Parameter decoder: Decoder for the content.
    /// - Throws: `DecodingError` when the content has no source, or its ``Copy`` is not valid.
    init(decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        // Some subspecies have no name of their own, and nothing copies those.
        uid = try UID(
            container.decodeIfPresent(String.self, forKey: .name) ?? "",
            source: container.decode(String.self, forKey: .source),
        )
        copy = try container.decodeIfPresent(Copy<Content>.self, forKey: .copy)
        self.decoder = decoder

        if let copy, !copy.templates.isEmpty, Content.Template.self == Never.self {
            throw DecodingError.dataCorruptedError(
                forKey: .copy,
                in: container,
                debugDescription: "Content has no templates to apply",
            )
        }
    }

    /// Decodes the content as a copy of its parent.
    /// - Parameters:
    ///   - copy: Instructions for copying the parent.
    ///   - parent: Content that the copy starts from.
    ///   - templates: Templates that the copy applies, in order.
    /// - Returns: The content.
    /// - Throws: `DecodingError` when the data is not valid, or a change can't be made.
    func content(
        copying copy: Copy<Content>,
        of parent: Content,
        applying templates: [Content.Template],
    ) throws -> Content {
        // {"name": "Dagger of Doom", "source": "HB", "_copy": {"name": "Dagger", "source": "PHB", "_mod": {...}}}
        let copyContainer = try decoder.container(keyedBy: CodingKeys.self)
            .nestedContainer(keyedBy: Copy<Content>.CodingKeys.self, forKey: .copy)
        var content = try Content(
            from: decoder,
            copying: parent,
            preserving: copy.preserve,
            changes: copyContainer,
            applying: templates,
        )
        content.copyOf = parent.uid
        return content
    }
}

/// Decodes the content of an array, each after its parent.
private struct CopyResolver<Content: CopyDecodable> {
    /// Parents from other files, and templates.
    let configuration: CopyDecodingConfiguration<Content>

    /// Content decoded so far, by index, with `nil` for the copies whose parent or template is missing.
    private var decoded: [Int: Content?] = [:]

    /// Indexes of the content being decoded, to find a copy that leads back to itself.
    private var decoding: Set<Int> = []

    /// Content of the array, read as far as its identity and parent.
    let elements: [CopyElement<Content>]

    /// Index of the first content of the array with each identity.
    let indexes: [UID: Int]

    /// Parents that are in neither the array nor ``configuration``, and templates that aren't in the latter.
    private(set) var unresolved = UnresolvedCopiesError()

    /// Creates a resolver for the content of an array.
    /// - Parameters:
    ///   - elements: Content of the array.
    ///   - configuration: Parents from other files, and templates.
    init(elements: [CopyElement<Content>], configuration: CopyDecodingConfiguration<Content>) {
        self.configuration = configuration
        self.elements = elements
        indexes = elements.indices.reversed().reduce(into: [:]) { $0[elements[$1].uid] = $1 }
    }

    /// Returns the content at an index, decoding its parent first when it is a copy.
    /// - Parameter index: Index of the content in the array.
    /// - Returns: The content, or `nil` when it copies content, or applies a template, that is missing.
    /// - Throws: `DecodingError` when the data is not valid, or a copy leads back to itself.
    mutating func content(at index: Int) throws -> Content? {
        if let content = decoded[index] {
            return content
        }

        let element = elements[index]
        guard let copy = element.copy else {
            let content = try Content(from: element.decoder)
            decoded[index] = content
            return content
        }

        guard !decoding.contains(index) else {
            throw DecodingError.dataCorrupted(DecodingError.Context(
                codingPath: element.decoder.codingPath,
                debugDescription: "Copy of \(element.uid.string) leads back to itself",
            ))
        }
        decoding.insert(index)
        defer { decoding.remove(index) }

        let parent: Content?
        if let parentIndex = indexes[copy.uid] {
            parent = try content(at: parentIndex)
        } else {
            parent = configuration.parents[copy.uid]
            if parent == nil { unresolved.uids.insert(copy.uid) }
        }
        let missingTemplates = copy.templates.filter { configuration.templates[$0] == nil }
        unresolved.templates.formUnion(missingTemplates)

        let content: Content? = if let parent, missingTemplates.isEmpty {
            try element.content(
                copying: copy,
                of: parent,
                applying: copy.templates.compactMap { configuration.templates[$0] },
            )
        } else {
            nil
        }
        decoded[index] = .some(content)
        return content
    }
}

extension KeyedDecodingContainer {
    /// Error for a change to a property that content can't make changes to.
    /// - Parameter key: Key of the property.
    /// - Returns: Error to throw.
    func unsupportedChange(forKey key: Key) -> DecodingError {
        .dataCorruptedError(
            forKey: key,
            in: self,
            debugDescription: "Property cannot be changed: \(key.stringValue)",
        )
    }
}
