//
//  Entry+Options+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.Options: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        count = try container.decodeIfPresent(Int.self, forKey: .count)
        style = try container.decodeIfPresent(Entry.List.Style.self, forKey: .style)
        entries = try container.decode([Entry].self, forKey: .entries)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encodeIfPresent(count, forKey: .count)
        try container.encodeIfPresent(style, forKey: .style)
        try container.encode(entries, forKey: .entries)
        try encodeCommonProperties(to: &container)
    }
}
