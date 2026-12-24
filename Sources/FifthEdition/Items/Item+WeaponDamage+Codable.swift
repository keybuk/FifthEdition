//
//  Item+WeaponDamage+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Item.WeaponDamage: Codable {
    enum CodingKeys: String, CodingKey {
        case roll = "dmg1"
        case type = "dmgType"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        roll = try container.decodeIfPresent(Dice.self, forKey: .roll)
        type = try container.decodeIfPresent(Damage.self, forKey: .type, configuration: .tag)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(roll, forKey: .roll)
        try container.encodeIfPresent(type, forKey: .type, configuration: .tag)
    }
}
