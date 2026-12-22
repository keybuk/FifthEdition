//
//  Creature+Variant+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension Creature.Variant: Codable {
    enum CodingKeys: String, CodingKey {
        case token
        case version = "_version"
    }

    public init(from decoder: any Decoder) throws {
        // The variant is an entry, with its token and version beside the entry's own keys.
        entry = try Entry(from: decoder)
        switch entry {
        case .inset, .variant:
            break
        default:
            throw DecodingError.dataCorrupted(DecodingError.Context(
                codingPath: decoder.codingPath,
                debugDescription: "Variant is neither a variant nor an inset entry",
            ))
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        token = try container.decodeIfPresent(CreatureToken.self, forKey: .token)
        version = try container.decodeIfPresent(Version.self, forKey: .version)
    }

    public func encode(to encoder: any Encoder) throws {
        try entry.encode(to: encoder)
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(token, forKey: .token)
        try container.encodeIfPresent(version, forKey: .version)
    }
}

extension Creature.Variant.Version: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case variant = "addAs"
        case namedEntries = "addHeadersAs"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decodeIfPresent(String.self, forKey: .name)
        source = try container.decodeIfPresent(String.self, forKey: .source)
        // {"name": "Arcanaloth (Summoner)", "addHeadersAs": "action"}, where addAs adds the whole variant as one item,
        // and addHeadersAs adds each of its named entries.
        adds = if let property = try container.decodeIfPresent(Property.self, forKey: .variant) {
            .variant(to: property)
        } else {
            try .namedEntries(to: container.decode(Property.self, forKey: .namedEntries))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(name, forKey: .name)
        try container.encodeIfPresent(source, forKey: .source)
        switch adds {
        case let .namedEntries(property): try container.encode(property, forKey: .namedEntries)
        case let .variant(property): try container.encode(property, forKey: .variant)
        }
    }
}
