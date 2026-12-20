//
//  Entry+List+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.List: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        items = try container.decode([Entry].self, forKey: .items)
        style = try container.decodeIfPresent(Entry.List.Style.self, forKey: .style)
        columns = try container.decodeIfPresent(Int.self, forKey: .columns)
        start = try container.decodeIfPresent(Int.self, forKey: .start)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(items, forKey: .items)
        try container.encodeIfPresent(style, forKey: .style)
        try container.encodeIfPresent(columns, forKey: .columns)
        try container.encodeIfPresent(start, forKey: .start)
        try encodeCommonProperties(to: &container)
    }
}
