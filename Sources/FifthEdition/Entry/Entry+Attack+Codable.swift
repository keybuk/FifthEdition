//
//  Entry+Attack+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.Attack: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        attackType = try container.decode(AttackType.self, forKey: .attackType)
        attackEntries = try container.decode([Entry].self, forKey: .attackEntries)
        hitEntries = try container.decode([Entry].self, forKey: .hitEntries)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(attackType, forKey: .attackType)
        try container.encode(attackEntries, forKey: .attackEntries)
        try container.encode(hitEntries, forKey: .hitEntries)
        try encodeCommonProperties(to: &container)
    }
}
