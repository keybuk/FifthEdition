//
//  Entry+OptFeature+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.OptFeature: Codable {
    public init(from decoder: any Decoder) throws {
        // Deprecated in the 5etools schema, which prefers "refOptionalfeature" and "statblock" entries.
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        prerequisite = try container.decodeIfPresent(String.self, forKey: .prerequisite)
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encodeIfPresent(prerequisite, forKey: .prerequisite)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try encodeCommonProperties(to: &container)
    }
}
