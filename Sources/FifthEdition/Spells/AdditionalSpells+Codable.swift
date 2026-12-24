//
//  AdditionalSpells+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension AdditionalSpells: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case ability
        case resourceName
        case innate
        case known
        case prepared
        case expanded
    }

    enum FrequencyCodingKeys: String, CodingKey {
        case rest
        case daily
        case atWill = "will"
        case ritual
        case resource
        case limited
        case usual = "_"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decodeIfPresent(String.self, forKey: .name)
        ability = try container.decodeIfPresent(SpellcastingAbility.self, forKey: .ability)
        resourceName = try container.decodeIfPresent(String.self, forKey: .resourceName)

        for access in Access.allCases where container.contains(access.codingKey) {
            let levels = try container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: access.codingKey)
            for key in levels.allKeys {
                guard let level = Level(string: key.stringValue) else {
                    throw DecodingError.dataCorruptedError(forKey: key,
                                                           in: levels,
                                                           debugDescription: "Unknown level: \(key.stringValue)")
                }

                // Value is an array of spells, or an object that groups them by how often they can be cast.
                if let spells = try? levels.decode(Set<Spell>.self, forKey: key) {
                    grants.insert(Grant(spells, access: access, level: level))
                } else {
                    let names = try levels.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: key)
                    if let name = names.allKeys
                        .first(where: { FrequencyCodingKeys(stringValue: $0.stringValue) == nil })
                    {
                        throw DecodingError.dataCorruptedError(forKey: name,
                                                               in: names,
                                                               debugDescription: "Unknown frequency: \(name.stringValue)")
                    }

                    let frequencies = try levels.nestedContainer(keyedBy: FrequencyCodingKeys.self, forKey: key)
                    for frequencyKey in frequencies.allKeys {
                        try grants.formUnion(Self.decodeGrants(from: frequencies, forKey: frequencyKey).map {
                            Grant($0.spells, access: access, level: level, frequency: $0.frequency)
                        })
                    }
                }
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(name, forKey: .name)
        try container.encodeIfPresent(ability, forKey: .ability)
        try container.encodeIfPresent(resourceName, forKey: .resourceName)

        for (access, grants) in Dictionary(grouping: grants, by: \.access) {
            var levels = container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: access.codingKey)
            for (level, grants) in Dictionary(grouping: grants, by: \.level) {
                let key = DynamicCodingKey(level.string)

                // Spells that are all cast in the usual way are an array.
                if grants.allSatisfy({ $0.frequency == .usual }) {
                    try levels.encode(Set(grants.flatMap(\.spells)), forKey: key)
                } else {
                    var frequencies = levels.nestedContainer(keyedBy: FrequencyCodingKeys.self, forKey: key)
                    for (frequency, grants) in Dictionary(grouping: grants, by: \.frequency) {
                        let spells = Set(grants.flatMap(\.spells))
                        let (frequencyKey, uses) = frequency.coding
                        if let uses {
                            // Another frequency may already have made the container for the key, which this then
                            // shares.
                            var usesContainer = frequencies.nestedContainer(
                                keyedBy: DynamicCodingKey.self,
                                forKey: frequencyKey,
                            )
                            try usesContainer.encode(spells, forKey: DynamicCodingKey(uses.string))
                        } else {
                            try frequencies.encode(spells, forKey: frequencyKey)
                        }
                    }
                }
            }
        }
    }

    /// Decodes the spells for a frequency, grouped by the number of uses when it has them.
    /// - Parameters:
    ///   - container: Container of the frequencies.
    ///   - key: Key of the frequency.
    /// - Returns: Spells that can be cast with each frequency.
    /// - Throws: `DecodingError` when a number of uses or a spell is not valid.
    private static func decodeGrants(
        from container: KeyedDecodingContainer<FrequencyCodingKeys>,
        forKey key: FrequencyCodingKeys,
    ) throws -> [(frequency: Frequency, spells: Set<Spell>)] {
        let frequency: (Uses) -> Frequency
        switch key {
        // "will": ["detect magic"]
        case .atWill: return try [(.atWill, container.decode(Set<Spell>.self, forKey: key))]
        // "ritual": ["find familiar"]
        case .ritual: return try [(.ritual, container.decode(Set<Spell>.self, forKey: key))]
        // "_": ["light#c"]
        case .usual: return try [(.usual, container.decode(Set<Spell>.self, forKey: key))]
        // "daily": {"1e": ["compulsion"]}
        case .daily: frequency = Frequency.daily
        // "limited": {"3": ["air bubble|aag"]}
        case .limited: frequency = Frequency.limited
        // "resource": {"2": ["thunderwave"]}
        case .resource: frequency = Frequency.resource
        // "rest": {"1": ["misty step"]}
        case .rest: frequency = Frequency.rest
        }

        let usesContainer = try container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: key)
        return try usesContainer.allKeys.map { usesKey in
            guard let uses = Uses(string: usesKey.stringValue) else {
                throw DecodingError.dataCorruptedError(forKey: usesKey,
                                                       in: usesContainer,
                                                       debugDescription: "Unknown uses: \(usesKey.stringValue)")
            }
            return try (frequency(uses), usesContainer.decode(Set<Spell>.self, forKey: usesKey))
        }
    }
}

extension AdditionalSpells.Spell: Codable {
    enum CodingKeys: String, CodingKey {
        case all
        case choose
        case count
    }

    enum ChooseCodingKeys: String, CodingKey {
        case from
        case count
    }

    public init(from decoder: any Decoder) throws {
        // Value is a string naming a spell, or an object.
        if let choice = try? decoder.singleValueContainer().decode(Choice.self) {
            self = .spell(choice.uid, level: choice.level)
            return
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        if let filter = try container.decodeIfPresent(String.self, forKey: .all) {
            // {"all": "level=1;2;3|class=Cleric"}
            self = .matching(filter: filter)
        } else if let filter = try? container.decode(String.self, forKey: .choose) {
            // {"choose": "level=0|class=Druid", "count": 2}
            self = try .matching(filter: filter, count: container.decodeIfPresent(Int.self, forKey: .count) ?? 1)
        } else {
            // {"choose": {"from": ["false life", "hex"], "count": 2}}
            let chooseContainer = try container.nestedContainer(keyedBy: ChooseCodingKeys.self, forKey: .choose)
            self = try .choice(chooseContainer.decode(Set<Choice>.self, forKey: .from),
                               count: chooseContainer.decodeIfPresent(Int.self, forKey: .count) ?? 1)
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .choice(choices, count: count):
            var container = encoder.container(keyedBy: CodingKeys.self)
            var chooseContainer = container.nestedContainer(keyedBy: ChooseCodingKeys.self, forKey: .choose)
            try chooseContainer.encode(choices, forKey: .from)
            try chooseContainer.encodeIfPresent(count != 1 ? count : nil, forKey: .count)
        case let .matching(filter: filter, count: nil):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(filter, forKey: .all)
        case let .matching(filter: filter, count: count?):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(filter, forKey: .choose)
            try container.encodeIfPresent(count != 1 ? count : nil, forKey: .count)
        case let .spell(uid, level: level):
            try Choice(uid, level: level).encode(to: encoder)
        }
    }
}

extension AdditionalSpells.Spell.Choice: Codable {
    public init(from decoder: any Decoder) throws {
        // Value is a string holding the name and source, and sometimes a level or c for a cantrip.
        let container = try decoder.singleValueContainer()
        let parts = try container.decode(String.self).split(separator: "#", maxSplits: 1).map(String.init)

        // The source is left out for spells in the Player's Handbook.
        let name = parts.first ?? ""
        uid = UID(string: name) ?? UID(name, source: "PHB")

        switch parts.dropFirst().first {
        // "false life"
        case nil: level = nil
        // "light#c"
        case "c"?: level = 0
        // "hellish rebuke#2"
        case let string?:
            guard let level = Int(string) else {
                throw DecodingError.dataCorruptedError(in: container,
                                                       debugDescription: "Unknown spell level: \(string)")
            }
            self.level = level
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        switch level {
        case nil: try container.encode(uid.string)
        case 0?: try container.encode("\(uid.string)#c")
        case let level?: try container.encode("\(uid.string)#\(level)")
        }
    }
}

extension AdditionalSpells.SpellcastingAbility: Codable {
    enum CodingKeys: String, CodingKey {
        case choose
    }

    /// Coded value of ``inherited``.
    private static let inheritedValue = "inherit"

    public init(from decoder: any Decoder) throws {
        // Value is an ability, the string "inherit", or an object with a choice of abilities.
        if let ability = try? Ability(from: decoder, configuration: .abbreviated) {
            self = .choice([ability])
        } else if let string = try? decoder.singleValueContainer().decode(String.self) {
            guard string == Self.inheritedValue else {
                throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath,
                                                        debugDescription: "Unknown ability: \(string)"))
            }
            self = .inherited
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self = try .choice(container.decode(Set<Ability>.self, forKey: .choose, configuration: .abbreviated))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .choice(abilities):
            if abilities.count == 1, let ability = abilities.first {
                try ability.encode(to: encoder, configuration: .abbreviated)
            } else {
                var container = encoder.container(keyedBy: CodingKeys.self)
                try container.encode(abilities, forKey: .choose, configuration: .abbreviated)
            }
        case .inherited:
            var container = encoder.singleValueContainer()
            try container.encode(Self.inheritedValue)
        }
    }
}

private extension AdditionalSpells.Access {
    /// Coding key holding the spells that the character has in this way.
    var codingKey: AdditionalSpells.CodingKeys {
        switch self {
        case .expanded: .expanded
        case .innate: .innate
        case .known: .known
        case .prepared: .prepared
        }
    }
}

private extension AdditionalSpells.Frequency {
    /// Coding key holding the spells that can be cast this often, and the uses that they are grouped by.
    var coding: (AdditionalSpells.FrequencyCodingKeys, AdditionalSpells.Uses?) {
        switch self {
        case .atWill: (.atWill, nil)
        case let .daily(uses): (.daily, uses)
        case let .limited(uses): (.limited, uses)
        case let .resource(uses): (.resource, uses)
        case let .rest(uses): (.rest, uses)
        case .ritual: (.ritual, nil)
        case .usual: (.usual, nil)
        }
    }
}

private extension AdditionalSpells.Level {
    /// Initialize from the key used in data files.
    /// - Parameter string: Level such as `3`, spell level such as `s3`, or `_` for any level.
    init?(string: String) {
        if string == "_" {
            self = .any
        } else if let level = Int(string) {
            self = .level(level)
        } else if string.hasPrefix("s"), let level = Int(string.dropFirst()) {
            self = .spellLevel(level)
        } else {
            return nil
        }
    }

    /// Key used in data files.
    var string: String {
        switch self {
        case .any: "_"
        case let .level(level): "\(level)"
        case let .spellLevel(level): "s\(level)"
        }
    }
}

private extension AdditionalSpells.Uses {
    /// Initialize from the key used in data files.
    /// - Parameter string: Number such as `3`, `pb`, `halfPb`, `mod`, or an abbreviated ability; followed by `e` when
    ///   it applies to each spell.
    init?(string: String) {
        // No ability's abbreviation ends in e, and nor does anything else but a number for each spell.
        isEach = string.hasSuffix("e")
        let string = if isEach { String(string.dropLast()) } else { string }
        switch string {
        case "halfPb": count = .halfProficiencyBonus
        case "mod": count = .spellcastingModifier
        case "pb": count = .proficiencyBonus
        default:
            if let number = Int(string) {
                count = .number(number)
            } else if let ability = Ability(abbreviation: string) {
                count = .modifier(ability)
            } else {
                return nil
            }
        }
    }

    /// Key used in data files.
    var string: String {
        let string = switch count {
        case .halfProficiencyBonus: "halfPb"
        case let .modifier(ability): ability.abbreviation
        case let .number(number): "\(number)"
        case .proficiencyBonus: "pb"
        case .spellcastingModifier: "mod"
        }
        return if isEach { "\(string)e" } else { string }
    }
}
