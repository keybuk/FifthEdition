//
//  Entry+AbilityGeneric+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.AbilityGeneric: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entry = try container.decode(String.self, forKey: .entry)
        attributes = try container
            .decodeIfPresent([Ability].self, forKey: .attributes, configuration: .abbreviated) ?? []
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(entry, forKey: .entry)
        try container.encodeIfPresent(!attributes.isEmpty ? attributes : nil,
                                      forKey: .attributes,
                                      configuration: .abbreviated)
        try encodeCommonProperties(to: &container)
    }
}
