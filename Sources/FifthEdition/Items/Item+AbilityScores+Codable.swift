//
//  Item+AbilityScores+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Item.AbilityScores: Codable {
    enum CodingKeys: String, CodingKey {
        case scores = "static"
        case choice = "choose"
        case amount
        case count
        case from
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if container.contains(.scores) {
            // {"static": {"con": 19}}
            scores = try container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: .scores).decodeAbilities()
        }

        if container.contains(.choice) {
            // {"choose": [{"from": ["int", "wis", "cha"], "count": 1, "amount": 2}]}
            var choices = try container.nestedUnkeyedContainer(forKey: .choice)
            choice = try choices.decode(Choice.self)
            guard choices.isAtEnd else {
                throw DecodingError.dataCorruptedError(
                    forKey: .choice,
                    in: container,
                    debugDescription: "More than one choice of ability scores",
                )
            }
        } else if container.contains(.from) {
            // {"from": ["int", "wis", "cha"], "count": 1, "amount": 2}
            choice = try Choice(from: decoder)
        }

        // {"wis": 2}
        increases = try decoder.container(keyedBy: DynamicCodingKey.self).decodeAbilities(
            except: Set(container.allKeys.map(\.stringValue)),
        )
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        if !scores.isEmpty {
            var scoresContainer = container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: .scores)
            try scoresContainer.encodeAbilities(scores)
        }
        try container.encodeIfPresent(choice.map { [$0] }, forKey: .choice)

        var increasesContainer = encoder.container(keyedBy: DynamicCodingKey.self)
        try increasesContainer.encodeAbilities(increases)
    }
}

extension Item.AbilityScores.Choice: Codable {
    enum CodingKeys: String, CodingKey {
        case from
        case count
        case amount
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        from = try container.decode(Set<Ability>.self, forKey: .from, configuration: .abbreviated)
        count = try container.decodeIfPresent(Int.self, forKey: .count) ?? 1
        amount = try container.decodeIfPresent(Int.self, forKey: .amount) ?? 1
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(from, forKey: .from, configuration: .abbreviated)
        try container.encode(count, forKey: .count)
        try container.encode(amount, forKey: .amount)
    }
}

private extension KeyedDecodingContainer<DynamicCodingKey> {
    /// Decodes a number for each ability.
    /// - Parameter names: Keys that aren't abilities.
    /// - Returns: The numbers, by ability.
    /// - Throws: `DecodingError` when another key isn't an ability, or its value isn't a number.
    func decodeAbilities(except names: Set<String> = []) throws -> [Ability: Int] {
        try allKeys.filter { !names.contains($0.stringValue) }.reduce(into: [:]) { abilities, key in
            guard let ability = Ability(abbreviation: key.stringValue) else {
                throw DecodingError.dataCorruptedError(
                    forKey: key,
                    in: self,
                    debugDescription: "Unknown ability: \(key.stringValue)",
                )
            }
            abilities[ability] = try decode(Int.self, forKey: key)
        }
    }
}

private extension KeyedEncodingContainer<DynamicCodingKey> {
    /// Encodes a number for each ability.
    /// - Parameter abilities: The numbers, by ability.
    /// - Throws: `EncodingError` when a number can't be encoded.
    mutating func encodeAbilities(_ abilities: [Ability: Int]) throws {
        for (ability, value) in abilities {
            try encode(value, forKey: DynamicCodingKey(ability.abbreviation))
        }
    }
}
