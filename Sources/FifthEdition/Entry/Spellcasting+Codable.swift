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

        // A spellcasting entry that a copy adds leaves out the type.
        let type = try container.decodeIfPresent(String.self, forKey: .type) ?? Self.typeValue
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

        spells = try Self.decodeSpells(from: container)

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

        try Self.encodeSpells(spells, to: &container)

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

    /// Decodes the spells of each list in a spellcasting entry, grouped by casting.
    /// - Parameter container: Container of the spellcasting entry.
    /// - Returns: The spells of each list the entry has.
    /// - Throws: `DecodingError` when a list is not valid.
    static func decodeSpells(from container: KeyedDecodingContainer<CodingKeys>) throws -> [List: [Casting: [Spell]]] {
        var spells: [List: [Casting: [Spell]]] = [:]
        for list in List.allCases where container.contains(list.codingKey) {
            let key = list.codingKey

            switch list {
            case .constant, .ritual, .will:
                spells[list] = try [.always: container.decode([Spell].self, forKey: key)]
            case .charges, .daily, .legendary, .longRest, .monthly, .recharge, .rest, .weekly, .yearly:
                spells[list] = try Self.decodeCastings(from: container, in: list)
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
        return spells
    }

    /// Encodes the spells of each list in a spellcasting entry, grouped by casting.
    /// - Parameters:
    ///   - spells: Spells of each list the entry has.
    ///   - container: Container of the spellcasting entry.
    /// - Throws: `EncodingError` when a casting can't be used in its list.
    static func encodeSpells(
        _ spells: [List: [Casting: [Spell]]],
        to container: inout KeyedEncodingContainer<CodingKeys>,
    ) throws {
        for (list, castings) in spells where !castings.isEmpty {
            guard case .spells = list else {
                try encodeCastings(castings, in: list, to: &container)
                continue
            }

            // Slots are for the levels from the lower to the key; without slots, spells are at will.
            var nestedContainer = container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: list.codingKey)
            for (casting, spells) in castings {
                guard case let .slots(level, slots) = casting else {
                    throw invalidCasting(casting, in: list, container)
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

    /// Decodes the items of each casting in a list.
    /// - Parameters:
    ///   - container: Container of the spellcasting entry.
    ///   - list: List whose castings to decode.
    /// - Returns: The items of each casting in the list.
    /// - Throws: `DecodingError` when a casting is not valid for `list`, or an item is not valid.
    static func decodeCastings<Item: Decodable>(
        from container: KeyedDecodingContainer<CodingKeys>,
        in list: List,
    ) throws -> [Casting: [Item]] {
        let nestedContainer = try container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: list.codingKey)
        return try nestedContainer.allKeys.reduce(into: [Casting: [Item]]()) { castings, codingKey in
            guard let casting = Casting(key: codingKey.stringValue, in: list) else {
                throw DecodingError.dataCorruptedError(
                    forKey: codingKey,
                    in: nestedContainer,
                    debugDescription: "Invalid \(list.rawValue): \(codingKey.stringValue)",
                )
            }
            castings[casting] = try nestedContainer.decode([Item].self, forKey: codingKey)
        }
    }

    /// Encodes the items of each casting in a list.
    /// - Parameters:
    ///   - castings: Items of each casting in the list.
    ///   - list: List whose castings to encode.
    ///   - container: Container of the spellcasting entry.
    /// - Throws: `EncodingError` when a casting can't be used in `list`.
    static func encodeCastings(
        _ castings: [Casting: [some Encodable]],
        in list: List,
        to container: inout KeyedEncodingContainer<CodingKeys>,
    ) throws {
        switch list {
        case .constant, .ritual, .will:
            for (casting, items) in castings {
                guard case .always = casting else { throw invalidCasting(casting, in: list, container) }
                try container.encode(items, forKey: list.codingKey)
            }
        case .charges, .daily, .legendary, .longRest, .monthly, .recharge, .rest, .spells, .weekly, .yearly:
            var nestedContainer = container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: list.codingKey)
            for (casting, items) in castings {
                guard let key = casting.key(in: list) else { throw invalidCasting(casting, in: list, container) }
                try nestedContainer.encode(items, forKey: DynamicCodingKey(key))
            }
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

extension Spellcasting.Casting {
    /// Initialize from a coding key of a list of spells.
    /// - Parameters:
    ///   - key: Coding key of the casting.
    ///   - list: List the casting is in.
    /// - Returns: The casting, or `nil` when `key` is not valid for `list`.
    init?(key: String, in list: Spellcasting.List) {
        switch list {
        case .constant, .ritual, .will:
            // Not an object.
            return nil
        case .recharge:
            // Key is the lowest roll of the d6 on which the spells recharge.
            guard let lower = Int(key), (1...6).contains(lower) else { return nil }
            self = .recharge(lower...6)
        case .charges, .daily, .legendary, .longRest, .monthly, .rest, .weekly, .yearly:
            // Key is the number of uses, with an "e" suffix when that applies to each spell.
            let each = key.hasSuffix("e")
            guard let count = Int(each ? key.dropLast() : Substring(key)), count > 0 else { return nil }
            self = .uses(count, each: each)
        case .spells:
            // Key is the level of the spell slots, which a change gives without its slots.
            guard let level = Int(key), level >= 0 else { return nil }
            self = .slots(level: level...level, slots: 0)
        }
    }

    /// Returns the coding key of the casting in a list of spells.
    /// - Parameter list: List the casting is in.
    /// - Returns: The coding key, or `nil` when the casting can't be used in `list`, or the list's castings have no
    /// key.
    func key(in list: Spellcasting.List) -> String? {
        switch (list, self) {
        case let (.recharge, .recharge(range)):
            "\(range.lowerBound)"
        case let (.charges, .uses(count, each)), let (.daily, .uses(count, each)),
             let (.legendary, .uses(count, each)), let (.longRest, .uses(count, each)),
             let (.monthly, .uses(count, each)), let (.rest, .uses(count, each)), let (.weekly, .uses(count, each)),
             let (.yearly, .uses(count, each)):
            each ? "\(count)e" : "\(count)"
        case let (.spells, .slots(level, 0)) where level.lowerBound == level.upperBound:
            "\(level.upperBound)"
        default:
            nil
        }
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
