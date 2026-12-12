//
//  SpellSources+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//
//  Derived from schema/site/spells/sources.json
//  Version: 1.0.2

extension SpellSources: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        spells = try container.decode([String: [String: Classes]].self)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(spells)
    }
}

extension SpellSources.Classes {
    enum CodingKeys: String, CodingKey {
        case classes = "class"
        case classVariants = "classVariant"
    }
}
