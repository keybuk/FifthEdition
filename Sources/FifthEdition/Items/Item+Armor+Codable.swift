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
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        // "HA", "HA|XPHB"
        let type = try container.decodeIfPresent(Sourced<ItemType>.self, forKey: .type)
        category = switch type?.value {
        case .heavyArmor: .heavy
        case .lightArmor: .light
        case .mediumArmor: .medium
        case .shield: .shield
        default: nil
        }
        armorClass = try container.decode(Int.self, forKey: .armorClass)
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
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(armorClass, forKey: .armorClass)
        switch dexterity {
        case let .maximum(maximum): try container.encode(maximum, forKey: .dexterityMaximum)
        case .unlimited: try container.encodeNil(forKey: .dexterityMaximum)
        case .nothing, nil: break // Heavy armor and shields have no bonus without saying so.
        }
        try container.encodeIfPresent(hasStealthDisadvantage ? true : nil, forKey: .hasStealthDisadvantage)
        try container.encodeIfPresent(strength.map(String.init), forKey: .strength)
    }
}
