//
//  Item+AttachedSpells+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Item.AttachedSpells: Codable {
    enum CodingKeys: String, CodingKey {
        case rest
        case daily
        case limited
        case charges
        case resource
        case atWill = "will"
        case ritual
        case other
        case ability
        case resourceName
    }

    public init(from decoder: any Decoder) throws {
        // ["fire bolt", "produce flame"]
        if let strings = try? decoder.singleValueContainer().decode([String].self) {
            spells = [.other: Set(strings.map(UID.init(spell:)))]
            return
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        ability = try container.decodeIfPresent(Ability.self, forKey: .ability, configuration: .abbreviated)
        resourceName = try container.decodeIfPresent(String.self, forKey: .resourceName)

        for key in container.allKeys {
            switch key {
            case .ability, .resourceName: break
            // {"will": ["light"]}
            case .atWill: spells[.atWill] = try container.decodeSpells(forKey: key)
            case .other: spells[.other] = try container.decodeSpells(forKey: key)
            case .ritual: spells[.ritual] = try container.decodeSpells(forKey: key)
            // {"charges": {"1": ["jump"], "2": ["levitate"]}}, {"daily": {"1e": ["fabricate", "move earth"]}}
            case .charges, .daily, .limited, .resource, .rest:
                let usesContainer = try container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: key)
                for usesKey in usesContainer.allKeys {
                    guard let usage = Usage(key: key, uses: usesKey.stringValue) else {
                        throw DecodingError.dataCorruptedError(
                            forKey: usesKey,
                            in: usesContainer,
                            debugDescription: "Unknown number of uses: \(usesKey.stringValue)",
                        )
                    }
                    spells[usage] = try usesContainer.decodeSpells(forKey: usesKey)
                }
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        // Spells with nothing to say about their use are coded as an array.
        if ability == nil, resourceName == nil, spells.count == 1, let spells = spells[.other] {
            var container = encoder.singleValueContainer()
            try container.encode(spells.map(\.string))
            return
        }

        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(ability, forKey: .ability, configuration: .abbreviated)
        try container.encodeIfPresent(resourceName, forKey: .resourceName)

        // Collect the spells of each key, since a nested container can only be made once.
        var spellsByUses: [CodingKeys: [String: [String]]] = [:]
        for (usage, spells) in spells {
            let (key, uses) = usage.coding
            if let uses {
                spellsByUses[key, default: [:]][uses] = spells.map(\.string)
            } else {
                try container.encode(spells.map(\.string), forKey: key)
            }
        }
        for (key, spells) in spellsByUses {
            try container.encode(spells, forKey: key)
        }
    }
}

private extension Item.AttachedSpells.Usage {
    /// Initialize from the keys used in data files.
    /// - Parameters:
    ///   - key: Key that says how the spells are used.
    ///   - uses: Number of times or charges, followed by `e` when it applies to each spell.
    init?(key: Item.AttachedSpells.CodingKeys, uses: String) {
        let isEach = uses.hasSuffix("e")
        guard let count = Int(isEach ? String(uses.dropLast()) : uses) else { return nil }

        switch (key, isEach) {
        case (.charges, false): self = .charges(count)
        case (.daily, _): self = .daily(count, isEach: isEach)
        case (.limited, _): self = .limited(count, isEach: isEach)
        case (.resource, false): self = .resource(count)
        case (.rest, _): self = .rest(count, isEach: isEach)
        default: return nil
        }
    }

    /// Key that says how the spells are used, and that of the number of times or charges when there is one.
    var coding: (Item.AttachedSpells.CodingKeys, String?) {
        switch self {
        case .atWill: (.atWill, nil)
        case let .charges(count): (.charges, "\(count)")
        case let .daily(count, isEach): (.daily, isEach ? "\(count)e" : "\(count)")
        case let .limited(count, isEach): (.limited, isEach ? "\(count)e" : "\(count)")
        case .other: (.other, nil)
        case let .resource(count): (.resource, "\(count)")
        case let .rest(count, isEach): (.rest, isEach ? "\(count)e" : "\(count)")
        case .ritual: (.ritual, nil)
        }
    }
}

private extension KeyedDecodingContainer {
    /// Decodes a list of spells.
    /// - Parameter key: Key of the list.
    /// - Returns: Identifiers of the spells.
    /// - Throws: `DecodingError` when the value isn't an array of strings.
    func decodeSpells(forKey key: Key) throws -> Set<UID> {
        try Set(decode([String].self, forKey: key).map(UID.init(spell:)))
    }
}

private extension UID {
    /// Initialize from the identifier of a spell, which is one of the 2014 Player's Handbook when it names no source.
    /// - Parameter string: Name of the spell, and its source when it isn't the usual one.
    init(spell string: String) {
        self = UID(string: string) ?? UID(string, source: "PHB")
    }
}
