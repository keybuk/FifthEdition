//
//  Spellcasting+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import Foundation

extension Spellcasting: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case type
        case source
        case page
        case id
        case inSrd = "srd"
        case inSrd52 = "srd52"
        case inBasicRules = "basicRules"
        case inBasicRules2024 = "basicRules2024"
        case headerEntries
        case constant
        case will
        case ritual
        case rest
        case restLong
        case daily
        case weekly
        case monthly
        case yearly
        case charges
        case recharge
        case legendary
        case spells
        case hidden
        case footerEntries
        case ability
        case section = "displayAs"
        case chargesItem
    }

    /// Coded type of a spellcasting entry.
    static let typeValue = "spellcasting"

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        // TODO: _copy replacements omit the type.
        let type = try container.decode(String.self, forKey: .type)
        guard type == Self.typeValue else {
            throw DecodingError.dataCorruptedError(
                forKey: .type,
                in: container,
                debugDescription: "Expected type \"\(Self.typeValue)\", found \"\(type)\"",
            )
        }

        name = try container.decode(String.self, forKey: .name)
        source = try container.decodeIfPresent(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        id = try container.decodeIfPresent(String.self, forKey: .id)
        inSrd = try container.decodeIfPresent(Reference.self, forKey: .inSrd)
        inSrd52 = try container.decodeIfPresent(Reference.self, forKey: .inSrd52)
        inBasicRules = try container.decodeIfPresent(Bool.self, forKey: .inBasicRules)
        inBasicRules2024 = try container.decodeIfPresent(Bool.self, forKey: .inBasicRules2024)
        headerEntries = try container.decodeIfPresent([Entry].self, forKey: .headerEntries) ?? []

        // Each list is a property of the object, with a form that depends on the list.
        spells = [:]
        for list in List.allCases where container.contains(list.codingKey) {
            let key = list.codingKey

            switch list {
            case .constant, .ritual, .will:
                spells[list] = try [.always: container.decode([Spell].self, forKey: key)]
            case .recharge:
                spells[list] = try Self.decodeCastings(from: container, forKey: key) { string in
                    // Key is the lowest roll of the d6 on which the spells recharge.
                    guard let lower = Int(string), (1...6).contains(lower) else { return nil }
                    return .recharge(lower...6)
                }
            case .charges, .daily, .legendary, .longRest, .monthly, .rest, .weekly, .yearly:
                spells[list] = try Self.decodeCastings(from: container, forKey: key) { string in
                    // Key is the number of uses, with an "e" suffix when that applies to each spell.
                    let each = string.hasSuffix("e")
                    guard let count = Int(each ? string.dropLast() : Substring(string)), count > 0 else { return nil }
                    return .uses(count, each: each)
                }
            case .spells:
                let nestedContainer = try container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: key)
                spells[list] = try nestedContainer.allKeys.reduce(into: [Casting: [Spell]]()) { castings, codingKey in
                    // Key is the level of the spell slots.
                    guard let level = Int(codingKey.stringValue), level >= 0 else {
                        throw DecodingError.dataCorruptedError(
                            forKey: codingKey,
                            in: nestedContainer,
                            debugDescription: "Invalid spell level: \(codingKey.stringValue)",
                        )
                    }

                    // Without a lower level the slots are for this level only; without slots, spells are at will.
                    let levelContainer = try nestedContainer.nestedContainer(
                        keyedBy: LevelCodingKeys.self,
                        forKey: codingKey,
                    )
                    let lower = try levelContainer.decodeIfPresent(Int.self, forKey: .lower) ?? level
                    guard (0...level).contains(lower) else {
                        throw DecodingError.dataCorruptedError(
                            forKey: .lower,
                            in: levelContainer,
                            debugDescription: "Invalid lower spell level: \(lower)",
                        )
                    }
                    let slots = try levelContainer.decodeIfPresent(Int.self, forKey: .slots) ?? 0
                    castings[.slots(level: lower...level, slots: slots)] =
                        try levelContainer.decodeIfPresent([Spell].self, forKey: .spells) ?? []
                }
            }
        }

        hidden = try container.decodeIfPresent(Set<List>.self, forKey: .hidden) ?? []
        footerEntries = try container.decodeIfPresent([Entry].self, forKey: .footerEntries) ?? []

        ability = try container.decodeIfPresent(Ability.self, forKey: .ability, configuration: .abbreviated)

        section = try container.decodeIfPresent(Section.self, forKey: .section) ?? .trait

        // An item with no source is from the 2014 Dungeon Master's Guide, as 5etools assumes for items.
        if let string = try container.decodeIfPresent(String.self, forKey: .chargesItem) {
            chargesItem = UID(string: string) ?? UID(string, source: "DMG")
        } else {
            chargesItem = nil
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(name, forKey: .name)
        try container.encode(Self.typeValue, forKey: .type)
        try container.encodeIfPresent(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(id, forKey: .id)
        try container.encodeIfPresent(inSrd, forKey: .inSrd)
        try container.encodeIfPresent(inSrd52, forKey: .inSrd52)
        try container.encodeIfPresent(inBasicRules, forKey: .inBasicRules)
        try container.encodeIfPresent(inBasicRules2024, forKey: .inBasicRules2024)
        try container.encodeIfPresent(!headerEntries.isEmpty ? headerEntries : nil, forKey: .headerEntries)

        // Each list is a property of the object, with a form that depends on the list.
        for (list, castings) in spells where !castings.isEmpty {
            let key = list.codingKey

            switch list {
            case .constant, .ritual, .will:
                for (casting, spells) in castings {
                    guard case .always = casting else { throw Self.invalidCasting(casting, in: list, container) }
                    try container.encode(spells, forKey: key)
                }
            case .recharge:
                var nestedContainer = container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: key)
                for (casting, spells) in castings {
                    guard case let .recharge(range) = casting else {
                        throw Self.invalidCasting(casting, in: list, container)
                    }
                    try nestedContainer.encode(spells, forKey: DynamicCodingKey("\(range.lowerBound)"))
                }
            case .charges, .daily, .legendary, .longRest, .monthly, .rest, .weekly, .yearly:
                var nestedContainer = container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: key)
                for (casting, spells) in castings {
                    guard case let .uses(count, each) = casting else {
                        throw Self.invalidCasting(casting, in: list, container)
                    }
                    try nestedContainer.encode(spells, forKey: DynamicCodingKey(each ? "\(count)e" : "\(count)"))
                }
            case .spells:
                var nestedContainer = container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: key)
                for (casting, spells) in castings {
                    guard case let .slots(level, slots) = casting else {
                        throw Self.invalidCasting(casting, in: list, container)
                    }
                    var levelContainer = nestedContainer.nestedContainer(
                        keyedBy: LevelCodingKeys.self,
                        forKey: DynamicCodingKey("\(level.upperBound)"),
                    )
                    try levelContainer.encodeIfPresent(
                        level.lowerBound != level.upperBound ? level.lowerBound : nil,
                        forKey: .lower,
                    )
                    try levelContainer.encodeIfPresent(slots > 0 ? slots : nil, forKey: .slots)
                    try levelContainer.encode(spells, forKey: .spells)
                }
            }
        }

        try container.encodeIfPresent(!hidden.isEmpty ? hidden : nil, forKey: .hidden)
        try container.encodeIfPresent(!footerEntries.isEmpty ? footerEntries : nil, forKey: .footerEntries)
        try container.encodeIfPresent(ability, forKey: .ability, configuration: .abbreviated)
        try container.encodeIfPresent(section != .trait ? section : nil, forKey: .section)
        try container.encodeIfPresent(chargesItem?.string, forKey: .chargesItem)
    }
}

extension Spellcasting {
    enum LevelCodingKeys: String, CodingKey {
        case lower
        case slots
        case spells
    }

    /// Decodes an object of spell lists, converting each key to a casting.
    /// - Parameters:
    ///   - container: Container of the spellcasting entry.
    ///   - key: Key of the object within `container`.
    ///   - casting: Returns the casting for a key of the object, or `nil` when the key is not valid.
    fileprivate static func decodeCastings(
        from container: KeyedDecodingContainer<CodingKeys>,
        forKey key: CodingKeys,
        casting: (String) -> Casting?,
    ) throws -> [Casting: [Spell]] {
        let nestedContainer = try container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: key)
        return try nestedContainer.allKeys.reduce(into: [Casting: [Spell]]()) { castings, codingKey in
            guard let casting = casting(codingKey.stringValue) else {
                throw DecodingError.dataCorruptedError(
                    forKey: codingKey,
                    in: nestedContainer,
                    debugDescription: "Invalid \(key.stringValue): \(codingKey.stringValue)",
                )
            }
            castings[casting] = try nestedContainer.decode([Spell].self, forKey: codingKey)
        }
    }

    /// Returns the error for a casting that cannot be used in a list.
    fileprivate static func invalidCasting(
        _ casting: Casting,
        in list: List,
        _ container: KeyedEncodingContainer<CodingKeys>,
    ) -> EncodingError {
        EncodingError.invalidValue(casting, .init(
            codingPath: container.codingPath + [list.codingKey],
            debugDescription: "Casting cannot be used in the \(list.rawValue) list",
        ))
    }
}

extension Spellcasting.List {
    /// Coding key for the list.
    var codingKey: Spellcasting.CodingKeys {
        switch self {
        case .charges: .charges
        case .constant: .constant
        case .daily: .daily
        case .legendary: .legendary
        case .longRest: .restLong
        case .monthly: .monthly
        case .recharge: .recharge
        case .rest: .rest
        case .ritual: .ritual
        case .spells: .spells
        case .weekly: .weekly
        case .will: .will
        case .yearly: .yearly
        }
    }
}

extension Spellcasting.Spell: Codable {
    enum CodingKeys: String, CodingKey {
        case entry
        case isHidden = "hidden"
    }

    public init(from decoder: any Decoder) throws {
        // A spell that isn't hidden is given as a string, rather than as an object.
        if let value = try? decoder.singleValueContainer().decode(String.self) {
            // "{@spell fireball}"
            entry = value
            isHidden = false
        } else {
            // {"entry": "{@spell fireball}", "hidden": true}
            let container = try decoder.container(keyedBy: CodingKeys.self)
            entry = try container.decode(String.self, forKey: .entry)
            isHidden = try container.decodeIfPresent(Bool.self, forKey: .isHidden) ?? false
        }
    }

    public func encode(to encoder: any Encoder) throws {
        if isHidden {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(entry, forKey: .entry)
            try container.encode(isHidden, forKey: .isHidden)
        } else {
            var container = encoder.singleValueContainer()
            try container.encode(entry)
        }
    }
}
