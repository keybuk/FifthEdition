//
//  Entry+Quote+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.Quote: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entries = try container.decode([Entry].self, forKey: .entries)
        if let value = try? container.decodeIfPresent(String.self, forKey: .by) {
            by = [value]
        } else {
            by = try container.decodeIfPresent([String].self, forKey: .by) ?? []
        }
        from = try container.decodeIfPresent(String.self, forKey: .from)
        skipMarks = try container.decodeIfPresent(Bool.self, forKey: .skipMarks)
        skipItalics = try container.decodeIfPresent(Bool.self, forKey: .skipItalics)
        style = try container.decodeIfPresent(String.self, forKey: .style)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(entries, forKey: .entries)
        if by.count == 1 {
            try container.encode(by[0], forKey: .by)
        } else {
            try container.encodeIfPresent(!by.isEmpty ? by : nil, forKey: .by)
        }
        try container.encodeIfPresent(from, forKey: .from)
        try container.encodeIfPresent(skipMarks, forKey: .skipMarks)
        try container.encodeIfPresent(skipItalics, forKey: .skipItalics)
        try container.encodeIfPresent(style, forKey: .style)
        try encodeCommonProperties(to: &container)
    }
}
