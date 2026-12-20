//
//  Entry+Homebrew+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.Homebrew: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        movedTo = try container.decodeIfPresent(Entry.self, forKey: .movedTo)
        oldEntries = try container.decodeIfPresent([Entry].self, forKey: .oldEntries) ?? []
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encodeIfPresent(movedTo, forKey: .movedTo)
        try container.encodeIfPresent(!oldEntries.isEmpty ? oldEntries : nil, forKey: .oldEntries)
        try encodeCommonProperties(to: &container)
    }
}
