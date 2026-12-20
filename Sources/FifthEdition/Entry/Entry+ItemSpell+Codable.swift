//
//  Entry+ItemSpell+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.ItemSpell: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entry = try container.decode(Entry.self, forKey: .entry)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(entry, forKey: .entry)
        try encodeCommonProperties(to: &container)
    }
}
