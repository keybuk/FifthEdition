//
//  Entry+Entries+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.Entries: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entries = try container.decode([Entry].self, forKey: .entries)
        alias = try container.decodeIfPresent([String].self, forKey: .alias) ?? []
        style = try container.decodeIfPresent(String.self, forKey: .style)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(entries, forKey: .entries)
        try container.encodeIfPresent(!alias.isEmpty ? alias : nil, forKey: .alias)
        try container.encodeIfPresent(style, forKey: .style)
        try encodeCommonProperties(to: &container)
    }
}
