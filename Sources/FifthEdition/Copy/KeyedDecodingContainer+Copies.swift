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
    ///   - configuration: Configuration that holds the parents from other files, or `nil` to leave out the copies whose
    ///     parents aren't in the array.
    /// - Returns: The content in order, or an empty array when the key is absent.
    /// - Throws: ``UnresolvedCopiesError`` when there is a configuration and a parent is in neither it nor the array,
    ///   and `DecodingError` when the data is not valid, a copy leads back to itself, or can't make a change.
    func decodeCopies<Content: CopyDecodable>(
        _: Content.Type,
        forKey key: Key,
        configuration: CopyDecodingConfiguration<Content>?,
    ) throws -> [Content] {
        guard contains(key) else { return [] }

        // Read the identity and parent of each first, keeping its decoder to decode it once its parent is known.
        var container = try nestedUnkeyedContainer(forKey: key)
        var elements: [CopyElement<Content>] = []
        while !container.isAtEnd {
            try elements.append(CopyElement(decoder: container.superDecoder()))
        }

        var resolver = CopyResolver(elements: elements, parents: configuration?.parents ?? [:])
        let contents = try elements.indices.compactMap { try resolver.content(at: $0) }
        if configuration != nil, !resolver.missing.isEmpty {
            throw UnresolvedCopiesError(resolver.missing)
        }
        return contents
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
    /// - Throws: `DecodingError` when the content has no name or source, or its ``Copy`` is not valid.
    init(decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        uid = try UID(
            container.decode(String.self, forKey: .name),
            source: container.decode(String.self, forKey: .source),
        )
        copy = try container.decodeIfPresent(Copy<Content>.self, forKey: .copy)
        self.decoder = decoder

        if let copy, !copy.templates.isEmpty {
            throw DecodingError.dataCorruptedError(
                forKey: .copy,
                in: container,
                debugDescription: "Only creatures can apply templates",
            )
        }
    }

    /// Decodes the content as a copy of its parent.
    /// - Parameters:
    ///   - copy: Instructions for copying the parent.
    ///   - parent: Content that the copy starts from.
    /// - Returns: The content.
    /// - Throws: `DecodingError` when the data is not valid, or a change can't be made.
    func content(copying copy: Copy<Content>, of parent: Content) throws -> Content {
        // {"name": "Dagger of Doom", "source": "HB", "_copy": {"name": "Dagger", "source": "PHB", "_mod": {
        //     "weight": "remove", "entries": {"mode": "appendArr", "items": [...]}
        // }}}
        let copyContainer = try decoder.container(keyedBy: CodingKeys.self)
            .nestedContainer(keyedBy: Copy<Content>.CodingKeys.self, forKey: .copy)
        let changesContainer: KeyedDecodingContainer<Content.CodingKeys>? = if copyContainer.contains(.change) {
            try copyContainer.nestedContainer(keyedBy: Content.CodingKeys.self, forKey: .change)
        } else {
            nil
        }

        // Changes to properties that the content doesn't have would otherwise be lost.
        if copyContainer.contains(.change) {
            let namesContainer = try copyContainer.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: .change)
            for name in namesContainer.allKeys where Content.CodingKeys(stringValue: name.stringValue) == nil {
                throw DecodingError.dataCorruptedError(
                    forKey: name,
                    in: namesContainer,
                    debugDescription: "Change to unknown property: \(name.stringValue)",
                )
            }
        }

        let removed = changesContainer?.allKeys.filter { key in
            (try? changesContainer?.decode(String.self, forKey: key)) == "remove"
        } ?? []

        // Take what the copy leaves out, unless it describes the parent's printing or the copy removes it.
        var content = try Content(from: decoder)
        content.copyOf = parent.uid
        let container = try decoder.container(keyedBy: Content.CodingKeys.self)
        for key in Content.CodingKeys.allCases where !container.contains(key) && !removed.contains(key) {
            if let property = Content.PreservableProperty(rawValue: key.stringValue),
               !copy.preserve.contains(property)
            {
                continue
            }
            content.inherit(key, from: parent)
        }

        // Then make the changes.
        if let changesContainer {
            do {
                for key in Content.CodingKeys.allCases where changesContainer.contains(key) && !removed.contains(key) {
                    try content.change(key, from: changesContainer)
                }
            } catch let error as CopyError {
                throw DecodingError.dataCorruptedError(
                    forKey: .change,
                    in: copyContainer,
                    debugDescription: "Cannot make change: \(error)",
                )
            }
        }
        return content
    }
}

/// Decodes the content of an array, each after its parent.
private struct CopyResolver<Content: CopyDecodable> {
    /// Content decoded so far, by index, with `nil` for the copies whose parent is missing.
    private var decoded: [Int: Content?] = [:]

    /// Indexes of the content being decoded, to find a copy that leads back to itself.
    private var decoding: Set<Int> = []

    /// Content of the array, read as far as its identity and parent.
    let elements: [CopyElement<Content>]

    /// Index of the first content of the array with each identity.
    let indexes: [UID: Int]

    /// Parents that are in neither the array nor ``parents``.
    private(set) var missing: Set<UID> = []

    /// Content from other files.
    let parents: [UID: Content]

    /// Creates a resolver for the content of an array.
    /// - Parameters:
    ///   - elements: Content of the array.
    ///   - parents: Content from other files, by identity.
    init(elements: [CopyElement<Content>], parents: [UID: Content]) {
        self.elements = elements
        self.parents = parents
        indexes = elements.indices.reversed().reduce(into: [:]) { $0[elements[$1].uid] = $1 }
    }

    /// Returns the content at an index, decoding its parent first when it is a copy.
    /// - Parameter index: Index of the content in the array.
    /// - Returns: The content, or `nil` when it copies content that is missing.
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
            parent = parents[copy.uid]
            if parent == nil { missing.insert(copy.uid) }
        }

        let content = try parent.map { try element.content(copying: copy, of: $0) }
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
