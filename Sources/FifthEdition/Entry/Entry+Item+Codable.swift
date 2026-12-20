//
//  Entry+Item+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.Item: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entry = try container.decodeIfPresent(Entry.self, forKey: .entry)
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        style = try container.decodeIfPresent(String.self, forKey: .style)
        nameDot = try container.decodeIfPresent(Bool.self, forKey: .nameDot)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encodeIfPresent(entry, forKey: .entry)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encodeIfPresent(style, forKey: .style)
        try container.encodeIfPresent(nameDot, forKey: .nameDot)
        try encodeCommonProperties(to: &container)
    }
}
