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
                // {"header": "Dwarf (Duergar)", "source": "MTF", "statblock": true}
                statblock = try .named(source: container.decodeIfPresent(String.self, forKey: .source))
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
