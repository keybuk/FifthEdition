//
//  Proficiencies+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Proficiencies: Codable {
    enum CodingKeys: String, CodingKey {
        case choose
    }

    public init(from decoder: any Decoder) throws {
        // Value is an object, whose keys are the names of values and groups.
        let container = try decoder.container(keyedBy: DynamicCodingKey.self)
        for key in container.allKeys {
            switch try Option(name: key.stringValue, codingPath: container.codingPath + [key]) {
            // "choose": {"from": ["arcana", "history"], "count": 1}
            // "choose": [{"from": ["anySkill", "anyTool"], "count": 3}]
            case nil:
                if let choices = try? container.decode([Choice].self, forKey: key) {
                    self.choices.formUnion(choices)
                } else {
                    try choices.insert(container.decode(Choice.self, forKey: key))
                }
            // "anyArtisansTool": 1
            case let .group(group)?:
                try choices.insert(Choice(from: [.group(group)], count: container.decode(Int.self, forKey: key)))
            // "stealth": true
            case let .value(value)?:
                if try container.decode(Bool.self, forKey: key) {
                    values.insert(value)
                }
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: DynamicCodingKey.self)
        for value in values {
            try container.encode(true, forKey: DynamicCodingKey(value.proficiencyName))
        }

        // A choice from one group is coded as the number to choose.
        var choices: [Choice] = []
        for choice in self.choices {
            if choice.from.count == 1, case let .group(group) = choice.from.first {
                try container.encode(choice.count, forKey: DynamicCodingKey(group.rawValue))
            } else {
                choices.append(choice)
            }
        }

        // Only skills, tools and languages together are coded as an array, even for a single choice.
        let key = DynamicCodingKey(CodingKeys.choose.stringValue)
        if Value.self == SkillToolOrLanguage.self || choices.count > 1 {
            try container.encodeIfPresent(!choices.isEmpty ? choices : nil, forKey: key)
        } else {
            try container.encodeIfPresent(choices.first, forKey: key)
        }
    }
}

extension Proficiencies.Choice: Codable {
    enum CodingKeys: String, CodingKey {
        case from
        case count
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        from = try container.decode(Set<Proficiencies.Option>.self, forKey: .from)
        count = try container.decodeIfPresent(Int.self, forKey: .count) ?? 1
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(from, forKey: .from)
        try container.encodeIfPresent(count != 1 ? count : nil, forKey: .count)
    }
}

extension Proficiencies.Option: Codable {
    public init(from decoder: any Decoder) throws {
        // Value is the name of a value or group.
        let name = try decoder.singleValueContainer().decode(String.self)
        guard let option = try Self(name: name, codingPath: decoder.codingPath) else {
            throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath,
                                                    debugDescription: "Unknown proficiency: \(name)"))
        }
        self = option
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case let .group(group): try container.encode(group.rawValue)
        case let .value(value): try container.encode(value.proficiencyName)
        }
    }
}

private extension Proficiencies.Option {
    /// Initialize from the name of a value or group.
    ///
    /// - Parameters:
    ///   - name: Name to look up.
    ///   - codingPath: Path to the name, for errors.
    /// - Returns: `nil` when the name is the key for choices rather than a value or group.
    /// - Throws: `DecodingError` when the name isn't known.
    init?(name: String, codingPath: [any CodingKey]) throws {
        if let group = Value.ProficiencyGroup(rawValue: name) {
            self = .group(group)
        } else if name == Proficiencies.CodingKeys.choose.stringValue {
            return nil
        } else if !name.hasPrefix("any"), let value = Value(proficiencyName: name) {
            // Tools and languages may have any name, so a new group would otherwise look like one of them.
            self = .value(value)
        } else {
            throw DecodingError.dataCorrupted(.init(codingPath: codingPath,
                                                    debugDescription: "Unknown proficiency: \(name)"))
        }
    }
}
