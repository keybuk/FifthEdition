//
//  Entry+Dice+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.Dice: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        toRoll = try container.decodeIfPresent([Roll].self, forKey: .toRoll) ?? []
        rollable = try container.decodeIfPresent(Bool.self, forKey: .rollable)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encodeIfPresent(!toRoll.isEmpty ? toRoll : nil, forKey: .toRoll)
        try container.encodeIfPresent(rollable, forKey: .rollable)
        try encodeCommonProperties(to: &container)
    }
}
