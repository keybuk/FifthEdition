//
//  Item+Armor+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Item.Armor: Codable {
    enum CodingKeys: String, CodingKey {
        case type
        case armorClass = "ac"
        case dexterityMaximum = "dexterityMax"
        case hasStealthDisadvantage = "stealth"
        case strength
        case special = "acSpecial"

        /// Added by FifthEdition, and not part of the schema.
        case category = "_armorCategory"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if let category = try container.decodeIfPresent(ArmorCategory.self, forKey: .category) {
            self.category = category
        } else if let type = try container.decodeIfPresent(Sourced<ItemType>.self, forKey: .type) {
            // "HA", "HA|XPHB"
            category = ArmorCategory(type.value)
        }
        armorClass = try container.decodeIfPresent(Int.self, forKey: .armorClass)
        if container.contains(.dexterityMaximum) {
            // A number, or null for no maximum.
            dexterity = if let maximum = try container.decodeIfPresent(Int.self, forKey: .dexterityMaximum) {
                .maximum(maximum)
            } else {
                .unlimited
            }
        }
        hasStealthDisadvantage = try container.decodeIfPresent(Bool.self, forKey: .hasStealthDisadvantage) ?? false
        if let string = try container.decodeIfPresent(String.self, forKey: .strength) {
            // "15"
            guard let strength = Int(string) else {
                throw DecodingError.dataCorruptedError(
                    forKey: .strength,
                    in: container,
                    debugDescription: "Strength is not a number: \(string)",
                )
            }
            self.strength = strength
        }
        special = try container.decodeIfPresent(String.self, forKey: .special)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(armorClass, forKey: .armorClass)
        switch dexterity {
        case let .maximum(maximum): try container.encode(maximum, forKey: .dexterityMaximum)
        case .unlimited: try container.encodeNil(forKey: .dexterityMaximum)
        case .nothing, nil: break // Heavy armor and shields have no bonus without saying so.
        }
        try container.encodeIfPresent(hasStealthDisadvantage ? true : nil, forKey: .hasStealthDisadvantage)
        try container.encodeIfPresent(strength.map(String.init), forKey: .strength)
        try container.encodeIfPresent(special, forKey: .special)
    }
}
