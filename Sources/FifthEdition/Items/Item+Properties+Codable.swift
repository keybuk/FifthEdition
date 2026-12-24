//
//  Item+Properties+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Item.Properties: Codable {
    enum CodingKeys: String, CodingKey {
        case versatileDamage = "dmg2"
        case values = "property"
        case range
        case reload
        case ammunition = "ammoType"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        versatileDamage = try container.decodeIfPresent(Dice.self, forKey: .versatileDamage)
        values = try container.decodeIfPresent(Set<Sourced<ItemProperty>>.self, forKey: .values) ?? []
        range = try container.decodeIfPresent(Item.WeaponRange.self, forKey: .range)
        reload = try container.decodeIfPresent(Int.self, forKey: .reload)
        if container.contains(.ammunition) {
            ammunition = try container.decodeUID(forKey: .ammunition, defaultSource: "DMG")
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(versatileDamage, forKey: .versatileDamage)
        try container.encodeIfPresent(!values.isEmpty ? values : nil, forKey: .values)
        try container.encodeIfPresent(range, forKey: .range)
        try container.encodeIfPresent(reload, forKey: .reload)
        try container.encodeIfPresent(ammunition?.string, forKey: .ammunition)
    }
}
