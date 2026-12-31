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
    func decodeCopies<Content: CopyResolvable>(
        _: Content.Type,
        forKey key: Key,
        configuration: CopyDecodingConfiguration<Content>?,
    ) throws -> [Content] {
        let (elements, unresolved) = try decodeCopyElements(Content.self, forKey: key, configuration: configuration)
        if configuration != nil, unresolved != UnresolvedCopiesError() {
            throw unresolved
        }
        guard let configuration else { return elements.map(\.content) }
        return elements.map { $0.content.inferringEdition(from: configuration.editions) }
    }

    /// Decodes an array of content, in which some may be copies of others, and leaves out those that are missing a
    /// parent or template.
    /// - Parameters:
    ///   - type: Type of the content.
    ///   - key: Key of the array.
    ///   - entity: Kind of the content, when it differs from the kind of its type.
    ///   - configuration: Configuration that holds templates, and the parents from other files.
    ///   - unresolved: Error to which the parents and templates that are missing are added.
    /// - Returns: The content in order, or an empty array when the key is absent.
    /// - Throws: `DecodingError` when the data is not valid, a copy leads back to itself, or can't make a change.
    func decodeCopies<Content: CopyResolvable>(
        _: Content.Type,
        forKey key: Key,
        entity: Entity = Content.entity,
        configuration: CopyDecodingConfiguration<Content>?,
        unresolved: inout UnresolvedCopiesError,
    ) throws -> [Content] {
        let copies = try decodeCopyElements(
            Content.self,
            forKey: key,
            entity: entity,
            configuration: configuration,
        )
        unresolved.formUnion(copies.unresolved)
        guard let configuration else { return copies.elements.map(\.content) }
        return copies.elements.map { $0.content.inferringEdition(from: configuration.editions) }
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
        var unresolved = UnresolvedCopiesError()
        let contents = try decodeCopiesAndVersions(
            Content.self,
            forKey: key,
            configuration: configuration,
            unresolved: &unresolved,
        )
        if configuration != nil, unresolved != UnresolvedCopiesError() {
            throw unresolved
        }
        return contents
    }

    /// Decodes an array of content, in which some may be copies of others, each followed by its versions, and leaves
    /// out those that are missing a parent or template.
    /// - Parameters:
    ///   - type: Type of the content.
    ///   - key: Key of the array.
    ///   - configuration: Configuration that holds templates, and the parents from other files.
    ///   - unresolved: Error to which the parents and templates that are missing are added.
    /// - Returns: The content in order, or an empty array when the key is absent.
    /// - Throws: `DecodingError` when the data is not valid, a copy leads back to itself, or can't make a change.
    func decodeCopiesAndVersions<Content: VersionDecodable>(
        _: Content.Type,
        forKey key: Key,
        configuration: CopyDecodingConfiguration<Content>?,
        unresolved: inout UnresolvedCopiesError,
    ) throws -> [Content] {
        let copies = try decodeCopyElements(Content.self, forKey: key, configuration: configuration)
        unresolved.formUnion(copies.unresolved)
        let contents = try copies.elements.flatMap { content, decoder in
            try [content] + content.decodeVersions(
                from: decoder,
                templates: configuration?.templates ?? [:],
                unresolved: &unresolved,
            )
        }

        // A version may be from another source than the content it is a version of.
        guard let configuration else { return contents }
        return contents.map { $0.inferringEdition(from: configuration.editions) }
    }

    /// Decodes an array of content, in which some may be copies of others, keeping the decoder of each.
    /// - Parameters:
    ///   - type: Type of the content.
    ///   - key: Key of the array.
    ///   - entity: Kind of the content, when it differs from the kind of its type.
    ///   - configuration: Configuration that holds templates, and the parents from other files.
    /// - Returns: The content in order, with the decoder of each, and an error that lists what is missing.
    /// - Throws: `DecodingError` when the data is not valid, a copy leads back to itself, or can't make a change.
    func decodeCopyElements<Content: CopyResolvable>(
        _: Content.Type,
        forKey key: Key,
        entity: Entity = Content.entity,
        configuration: CopyDecodingConfiguration<Content>?,
    ) throws -> (elements: [(content: Content, decoder: any Decoder)], unresolved: UnresolvedCopiesError) {
        guard contains(key) else { return ([], UnresolvedCopiesError()) }

        // Read the identity and parent of each first, keeping its decoder to decode it once its parent is known.
        var container = try nestedUnkeyedContainer(forKey: key)
        var elements: [CopyElement<Content>] = []
        while !container.isAtEnd {
            try elements.append(CopyElement(decoder: container.superDecoder()))
        }

        var resolver = CopyResolver(
            elements: elements,
            entity: entity,
            configuration: configuration ?? CopyDecodingConfiguration(editions: [:]),
        )
        let copies: [(content: Content, decoder: any Decoder)] = try elements.indices.compactMap { index in
            guard let content = try resolver.content(at: index) else { return nil }
            return (content, elements[index].decoder)
        }
        return (copies, resolver.unresolved)
    }
}

/// Content in an array, read only as far as its identity and the parent it copies.
private struct CopyElement<Content: CopyResolvable> {
    /// Coding keys that content of every type shares.
    enum CodingKeys: String, CodingKey {
        case copy = "_copy"
    }

    /// Instructions for copying the parent, when the content is a copy.
    let copy: Copy<Content>?

    /// Decoder for the content.
    let decoder: any Decoder

    /// Identity of the content.
    let identifier: Content.Identifier

    /// Reads the identity and parent of content.
    /// - Parameter decoder: Decoder for the content.
    /// - Throws: `DecodingError` when the content has no source, or its ``Copy`` is not valid.
    init(decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        identifier = try Content.decodeIdentifier(from: decoder)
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
}

/// Decodes the content of an array, each after its parent.
private struct CopyResolver<Content: CopyResolvable> {
    /// Parents from other files, and templates.
    let configuration: CopyDecodingConfiguration<Content>

    /// Content decoded so far, by index, with `nil` for the copies whose parent or template is missing.
    private var decoded: [Int: Content?] = [:]

    /// Indexes of the content being decoded, to find a copy that leads back to itself.
    private var decoding: Set<Int> = []

    /// Content of the array, read as far as its identity and parent.
    let elements: [CopyElement<Content>]

    /// Kind of the content.
    let entity: Entity

    /// Index of the first content of the array with each identity.
    let indexes: [Content.Identifier: Int]

    /// Parents that are in neither the array nor ``configuration``, and templates that aren't in the latter.
    private(set) var unresolved = UnresolvedCopiesError()

    /// Creates a resolver for the content of an array.
    /// - Parameters:
    ///   - elements: Content of the array.
    ///   - entity: Kind of the content.
    ///   - configuration: Parents from other files, and templates.
    init(elements: [CopyElement<Content>], entity: Entity, configuration: CopyDecodingConfiguration<Content>) {
        self.configuration = configuration
        self.elements = elements
        self.entity = entity
        indexes = elements.indices.reversed().reduce(into: [:]) { $0[elements[$1].identifier] = $1 }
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
                debugDescription: "Copy of \(element.identifier.uid.string) leads back to itself",
            ))
        }
        decoding.insert(index)
        defer { decoding.remove(index) }

        let parent: Content?
        if let parentIndex = indexes[copy.identifier] {
            parent = try content(at: parentIndex)
        } else {
            parent = configuration.parents[copy.identifier]
            if parent == nil { unresolved.parents[entity, default: []].insert(copy.identifier.uid) }
        }
        let missingTemplates = copy.templates.filter { configuration.templates[$0] == nil }
        unresolved.templates.formUnion(missingTemplates)

        let content: Content? = if let parent, missingTemplates.isEmpty {
            try Content(from: element.decoder, copying: parent, templates: configuration.templates)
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
