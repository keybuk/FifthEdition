//
//  CharacterClass+StartingProficiencies+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension CharacterClass.StartingProficiencies: Codable {
    enum CodingKeys: String, CodingKey {
        case armor
        case armorProficiencies
        case weapons
        case weaponProficiencies
        case tools
        case toolProficiencies
        case skills
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        armor = try container.decodeIfPresent([ArmorTraining].self, forKey: .armor) ?? []
        armorProficiencies = try container.decodeIfPresent(
            [Proficiencies<ArmorProficiency>].self,
            forKey: .armorProficiencies,
        ) ?? []
        weapons = try container.decodeIfPresent([WeaponTraining].self, forKey: .weapons) ?? []
        weaponProficiencies = try container
            .decodeIfPresent([WeaponProficiencies].self, forKey: .weaponProficiencies) ?? []
        tools = try container.decodeIfPresent([String].self, forKey: .tools) ?? []
        toolProficiencies = try container.decodeIfPresent([Proficiencies<Tool>].self, forKey: .toolProficiencies) ?? []
        skills = try container.decodeIfPresent([Proficiencies<Skill>].self, forKey: .skills) ?? []
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(!armor.isEmpty ? armor : nil, forKey: .armor)
        try container.encodeIfPresent(
            !armorProficiencies.isEmpty ? armorProficiencies : nil,
            forKey: .armorProficiencies,
        )
        try container.encodeIfPresent(!weapons.isEmpty ? weapons : nil, forKey: .weapons)
        try container.encodeIfPresent(
            !weaponProficiencies.isEmpty ? weaponProficiencies : nil,
            forKey: .weaponProficiencies,
        )
        try container.encodeIfPresent(!tools.isEmpty ? tools : nil, forKey: .tools)
        try container.encodeIfPresent(!toolProficiencies.isEmpty ? toolProficiencies : nil, forKey: .toolProficiencies)
        try container.encodeIfPresent(!skills.isEmpty ? skills : nil, forKey: .skills)
    }
}

extension CharacterClass.StartingProficiencies.ArmorTraining: Codable {
    enum CodingKeys: String, CodingKey {
        case category = "proficiency"
        case text = "full"
    }

    public init(from decoder: any Decoder) throws {
        // "light"
        if let container = try? decoder.singleValueContainer(), (try? container.decode(String.self)) != nil {
            self = try .category(container.decode(ArmorCategory.self))
            return
        }

        // {"proficiency": "shield", "full": "shields (druids will not wear armor or use shields made of metal)"}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self = try .described(
            container.decode(String.self, forKey: .text),
            category: container.decode(ArmorCategory.self, forKey: .category),
        )
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .category(category):
            var container = encoder.singleValueContainer()
            try container.encode(category)
        case let .described(text, category):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(category, forKey: .category)
            try container.encode(text, forKey: .text)
        }
    }
}

extension CharacterClass.StartingProficiencies.WeaponTraining: Codable {
    enum CodingKeys: String, CodingKey {
        case weapon = "proficiency"
        case isOptional = "optional"
    }

    public init(from decoder: any Decoder) throws {
        // "simple"
        // "{@item longsword|phb|longswords}"
        if let string = try? decoder.singleValueContainer().decode(String.self) {
            self.init(string: string)
            return
        }

        // {"proficiency": "firearms", "optional": true}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let string = try container.decode(String.self, forKey: .weapon)
        if try container.decode(Bool.self, forKey: .isOptional) {
            self = .optional(string)
        } else {
            self.init(string: string)
        }
    }

    /// Initialize from the name of a category, or text that describes weapons.
    /// - Parameter string: Name such as `simple`, or text such as `{@item longsword|phb|longswords}`.
    private init(string: String) {
        self = if let category = WeaponCategory(option: string) { .category(category) } else { .described(string) }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .category(category):
            var container = encoder.singleValueContainer()
            try container.encode(category)
        case let .described(text):
            var container = encoder.singleValueContainer()
            try container.encode(text)
        case let .optional(weapon):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(weapon, forKey: .weapon)
            try container.encode(true, forKey: .isOptional)
        }
    }
}
