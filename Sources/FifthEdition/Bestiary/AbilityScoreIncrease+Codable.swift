//
//  AbilityScoreIncrease+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension AbilityScoreIncrease: Codable {
    enum CodingKeys: String, CodingKey {
        case choice = "choose"
        case isHidden = "hidden"
        case maximum = "max"
    }

    public init(from decoder: any Decoder) throws {
        // Value is an object whose keys are abbreviated abilities, as well as the coding keys.
        let abilities = try decoder.container(keyedBy: DynamicCodingKey.self)
        for key in abilities.allKeys where CodingKeys(stringValue: key.stringValue) == nil {
            guard let ability = Ability(abbreviation: key.stringValue) else {
                throw DecodingError.dataCorruptedError(forKey: key,
                                                       in: abilities,
                                                       debugDescription: "Unknown ability: \(key.stringValue)")
            }
            self.abilities[ability] = try abilities.decode(Int.self, forKey: key)
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        choice = try container.decodeIfPresent(Choice.self, forKey: .choice)
        isHidden = try container.decodeIfPresent(Bool.self, forKey: .isHidden) ?? false
        maximum = try container.decodeIfPresent(Int.self, forKey: .maximum)
    }

    public func encode(to encoder: any Encoder) throws {
        var abilities = encoder.container(keyedBy: DynamicCodingKey.self)
        for (ability, amount) in self.abilities {
            try abilities.encode(amount, forKey: DynamicCodingKey(ability.abbreviation))
        }

        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(choice, forKey: .choice)
        try container.encodeIfPresent(isHidden ? true : nil, forKey: .isHidden)
        try container.encodeIfPresent(maximum, forKey: .maximum)
    }
}

extension AbilityScoreIncrease.Choice: Codable {
    enum CodingKeys: String, CodingKey {
        case from
        case count
        case amount
        case weighted
        case text = "entry"
    }

    enum WeightedCodingKeys: String, CodingKey {
        case from
        case weights
    }

    public init(from decoder: any Decoder) throws {
        // Amounts are a count of the same amount, or an array of weights that are usually different.
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if container.contains(.weighted) {
            let weightedContainer = try container.nestedContainer(keyedBy: WeightedCodingKeys.self, forKey: .weighted)
            from = try weightedContainer.decode(Set<Ability>.self, forKey: .from, configuration: .abbreviated)
            amounts = try weightedContainer.decode([Int].self, forKey: .weights)
        } else {
            from = try container.decode(Set<Ability>.self, forKey: .from, configuration: .abbreviated)
            amounts = try Array(repeating: container.decodeIfPresent(Int.self, forKey: .amount) ?? 1,
                                count: container.decodeIfPresent(Int.self, forKey: .count) ?? 1)
        }
        text = try container.decodeIfPresent(String.self, forKey: .text)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        if Set(amounts).count == 1, let amount = amounts.first {
            try container.encode(from, forKey: .from, configuration: .abbreviated)
            try container.encodeIfPresent(amounts.count != 1 ? amounts.count : nil, forKey: .count)
            try container.encodeIfPresent(amount != 1 ? amount : nil, forKey: .amount)
        } else {
            var weightedContainer = container.nestedContainer(keyedBy: WeightedCodingKeys.self, forKey: .weighted)
            try weightedContainer.encode(from, forKey: .from, configuration: .abbreviated)
            try weightedContainer.encode(amounts, forKey: .weights)
        }
        try container.encodeIfPresent(text, forKey: .text)
    }
}
