//
//  Item+SpeedChanges+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Item.SpeedChanges: Codable {
    enum CodingKeys: String, CodingKey {
        case multipliers = "multiply"
        case speeds = "static"
        case equalities = "equal"
        case bonuses = "bonus"
    }

    /// Key of a bonus to every speed.
    private static let allKey = DynamicCodingKey("*")

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        multipliers = try container.decodeIfPresent([Movement: Double].self, forKey: .multipliers) ?? [:]
        speeds = try container.decodeIfPresent([Movement: Int].self, forKey: .speeds) ?? [:]
        equalities = try container.decodeIfPresent([Movement: Movement].self, forKey: .equalities) ?? [:]

        if container.contains(.bonuses) {
            // {"bonus": {"*": 5}}, {"bonus": {"walk": 10}}
            let bonusContainer = try container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: .bonuses)
            for key in bonusContainer.allKeys {
                let value = try bonusContainer.decode(Int.self, forKey: key)
                if key.stringValue == Self.allKey.stringValue {
                    bonusToAll = value
                } else if let movement = Movement(rawValue: key.stringValue) {
                    bonuses[movement] = value
                } else {
                    throw DecodingError.dataCorruptedError(
                        forKey: key,
                        in: bonusContainer,
                        debugDescription: "Unknown speed: \(key.stringValue)",
                    )
                }
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(!multipliers.isEmpty ? multipliers : nil, forKey: .multipliers)
        try container.encodeIfPresent(!speeds.isEmpty ? speeds : nil, forKey: .speeds)
        try container.encodeIfPresent(!equalities.isEmpty ? equalities : nil, forKey: .equalities)

        if !bonuses.isEmpty || bonusToAll != nil {
            var bonusContainer = container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: .bonuses)
            for (movement, value) in bonuses {
                try bonusContainer.encode(value, forKey: DynamicCodingKey(movement.rawValue))
            }
            try bonusContainer.encodeIfPresent(bonusToAll, forKey: Self.allKey)
        }
    }
}
