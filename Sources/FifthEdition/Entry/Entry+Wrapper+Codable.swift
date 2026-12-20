//
//  Entry+Wrapper+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.Wrapper: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        wrapped = try container.decodeIfPresent(Entry.self, forKey: .wrapped)
        wrappeds = try container.decodeIfPresent([Entry].self, forKey: .wrappeds) ?? []
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encodeIfPresent(wrapped, forKey: .wrapped)
        try container.encodeIfPresent(!wrappeds.isEmpty ? wrappeds : nil, forKey: .wrappeds)
        try encodeCommonProperties(to: &container)
    }
}
