//
//  Contents+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/2/26.
//

extension Contents: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case headers
        case ordinal
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        headers = try container.decodeIfPresent([Header].self, forKey: .headers) ?? []
        ordinal = try container.decodeIfPresent(Ordinal.self, forKey: .ordinal)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(!headers.isEmpty ? headers : nil, forKey: .headers)
        try container.encodeIfPresent(ordinal, forKey: .ordinal)
    }
}

extension Header: Codable {
    enum CodingKeys: String, CodingKey {
        case header
        case source
        case depth
        case statblock
        case tag
        case uid
        case index
    }

    public init(from decoder: any Decoder) throws {
        // Value is an object or a string.
        if let value = try? decoder.singleValueContainer().decode(String.self) {
            header = value
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            header = try container.decode(String.self, forKey: .header)
            depth = try container.decodeIfPresent(Int.self, forKey: .depth)
            index = try container.decodeIfPresent(Int.self, forKey: .index)

            if try container.decodeIfPresent(Bool.self, forKey: .statblock) ?? false {
                if let tag = try container.decodeIfPresent(String.self, forKey: .tag) {
                    // {"header": "Druid", "statblock": true, "tag": "class", "uid": "Druid|WoW"}
                    let uid = try container.decode(String.self, forKey: .uid)
                    guard let reference = MarkupReference(headerTag: tag, uid: uid) else {
                        throw DecodingError.dataCorruptedError(
                            forKey: .tag,
                            in: container,
                            debugDescription: "Unknown tag \(tag)",
                        )
                    }
                    statblock = .content(reference)
                } else {
                    // {"header": "Dwarf (Duergar)", "source": "MTF", "statblock": true}
                    statblock = try .named(source: container.decodeIfPresent(String.self, forKey: .source))
                }
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        if depth == nil, index == nil, statblock == nil {
            var container = encoder.singleValueContainer()
            try container.encode(header)
        } else {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(header, forKey: .header)
            if case let .named(source) = statblock {
                try container.encodeIfPresent(source, forKey: .source)
            }
            try container.encodeIfPresent(depth, forKey: .depth)
            try container.encodeIfPresent(statblock != nil ? true : nil, forKey: .statblock)
            if case let .content(reference) = statblock {
                guard let (tag, uid) = reference.headerTagAndUID else {
                    let context = EncodingError.Context(codingPath: container.codingPath + [CodingKeys.uid],
                                                        debugDescription: "Heading can't refer to the content")
                    throw EncodingError.invalidValue(reference, context)
                }
                try container.encode(tag, forKey: .tag)
                try container.encode(uid, forKey: .uid)
            }
            try container.encodeIfPresent(index, forKey: .index)
        }
    }
}

extension Ordinal: Codable {
    enum CodingKeys: String, CodingKey {
        case type
        case identifier
    }

    /// Values of the `type` key of an ordinal.
    enum TypeCodingValues: String, Codable {
        /// Chapter.
        case chapter

        /// Appendix.
        case appendix

        /// Part.
        case part

        /// Episode.
        case episode

        /// Level.
        case level

        /// Section.
        case section
    }

    public init(from decoder: any Decoder) throws {
        // Value is an object mapped to an enum.
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let identifier = try container.decodeIfPresent(Page.self, forKey: .identifier)

        self = switch try container.decode(TypeCodingValues.self, forKey: .type) {
        case .chapter: .chapter(identifier)
        case .appendix: .appendix(identifier)
        case .part: .part(identifier)
        case .episode: .episode(identifier)
        case .level: .level(identifier)
        case .section: .section(identifier)
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case let .chapter(identifier):
            try container.encode(TypeCodingValues.chapter, forKey: .type)
            try container.encodeIfPresent(identifier, forKey: .identifier)
        case let .appendix(identifier):
            try container.encode(TypeCodingValues.appendix, forKey: .type)
            try container.encodeIfPresent(identifier, forKey: .identifier)
        case let .part(identifier):
            try container.encode(TypeCodingValues.part, forKey: .type)
            try container.encodeIfPresent(identifier, forKey: .identifier)
        case let .episode(identifier):
            try container.encode(TypeCodingValues.episode, forKey: .type)
            try container.encodeIfPresent(identifier, forKey: .identifier)
        case let .level(identifier):
            try container.encode(TypeCodingValues.level, forKey: .type)
            try container.encodeIfPresent(identifier, forKey: .identifier)
        case let .section(identifier):
            try container.encode(TypeCodingValues.section, forKey: .type)
            try container.encodeIfPresent(identifier, forKey: .identifier)
        }
    }
}

private extension MarkupReference {
    /// Creates a reference to the content that a heading is the stat block of.
    /// - Parameters:
    ///   - tag: Name of the markup tag for the kind of content.
    ///   - uid: Identifier of the content, in the form that the tag has.
    /// - Returns: `nil` if `tag` is not such a tag.
    init?(headerTag tag: String, uid: String) {
        let parts = uid.split(separator: "|", omittingEmptySubsequences: false).map(String.init)
        let name = parts[0]
        let source = parts.count > 1 ? parts[1] : nil

        switch tag {
        // "Druid|WoW"
        case "class":
            self = .characterClass(
                name: name,
                source: source,
                subclassName: nil,
                subclassSource: nil,
                feature: nil,
            )
        // "arcana|cleric|xphb|au"
        case "subclass":
            self = .subclass(
                name: name,
                className: source,
                classSource: parts.count > 2 ? parts[2] : nil,
                source: parts.count > 3 ? parts[3] : nil,
            )
        // "Tree Blight|CoS"
        default:
            guard let entity = Entity(markupTag: tag) else { return nil }
            self = .content(entity, name: name, source: source)
        }
    }

    /// Name of the markup tag, and identifier in the form that the tag has, that a heading refers to the content with,
    /// or `nil` when it can't.
    var headerTagAndUID: (tag: String, uid: String)? {
        switch self {
        case let .characterClass(name, source, nil, nil, nil):
            return ("class", [name, source].compactMap(\.self).joined(separator: "|"))
        case let .content(entity, name, source):
            guard let tag = entity.markupTag else { return nil }
            return (tag, [name, source].compactMap(\.self).joined(separator: "|"))
        case let .subclass(name, className?, classSource?, source):
            return ("subclass", [name, className, classSource, source].compactMap(\.self).joined(separator: "|"))
        default:
            return nil
        }
    }
}
