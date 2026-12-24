//
//  Item+Classification+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Item.Classification: Codable {
    enum CodingKeys: String, CodingKey {
        case baseItem
        case type
        case alternativeType = "typeAlt"
        case weaponCategory
        case age
        case poisonTypes
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if container.contains(.baseItem) {
            baseItem = try container.decodeUID(forKey: .baseItem, defaultSource: "PHB")
        }
        type = try container.decodeIfPresent(Sourced<ItemType>.self, forKey: .type)
        alternativeType = try container.decodeIfPresent(Sourced<ItemType>.self, forKey: .alternativeType)
        weaponCategory = try container.decodeIfPresent(WeaponCategory.self, forKey: .weaponCategory)
        age = try container.decodeIfPresent(Item.Age.self, forKey: .age)
        poisonTypes = try container.decodeIfPresent(Set<Item.PoisonType>.self, forKey: .poisonTypes) ?? []

        let kindsContainer = try decoder.container(keyedBy: DynamicCodingKey.self)
        kinds = try Set(Item.Kind.allCases.filter { kind in
            // {"sword": true, "weapon": true}
            try kindsContainer.decodeIfPresent(Bool.self, forKey: DynamicCodingKey(kind.rawValue)) ?? false
        })
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(baseItem?.string, forKey: .baseItem)
        try container.encodeIfPresent(type, forKey: .type)
        try container.encodeIfPresent(alternativeType, forKey: .alternativeType)
        try container.encodeIfPresent(weaponCategory, forKey: .weaponCategory)
        try container.encodeIfPresent(age, forKey: .age)
        try container.encodeIfPresent(!poisonTypes.isEmpty ? poisonTypes : nil, forKey: .poisonTypes)

        var kindsContainer = encoder.container(keyedBy: DynamicCodingKey.self)
        for kind in kinds {
            try kindsContainer.encode(true, forKey: DynamicCodingKey(kind.rawValue))
        }
    }
}
