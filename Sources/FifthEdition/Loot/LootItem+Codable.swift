//
//  LootItem+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension LootItem: Codable {
    enum CodingKeys: String, CodingKey {
        case min
        case max
        case item
        case spellLevel
        case items = "table"
        case choice = "choose"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let lowest = try container.decode(Int.self, forKey: .min)
        rolls = if container.contains(.max) {
            // {"min": 6, "max": 7}
            try container.decodeRange(from: .min, to: .max)
        } else {
            // {"min": 1}
            lowest...lowest
        }
        item = try container.decodeIfPresent(String.self, forKey: .item)
        spellLevel = try container.decodeIfPresent(Int.self, forKey: .spellLevel)
        items = try container.decodeIfPresent([LootItem].self, forKey: .items) ?? []
        choice = try container.decodeIfPresent(Choice.self, forKey: .choice)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeRange(rolls, from: .min, to: .max)
        try container.encodeIfPresent(item, forKey: .item)
        try container.encodeIfPresent(spellLevel, forKey: .spellLevel)
        try container.encodeIfPresent(!items.isEmpty ? items : nil, forKey: .items)
        try container.encodeIfPresent(choice, forKey: .choice)
    }
}

extension LootItem.Choice: Codable {
    enum CodingKeys: String, CodingKey {
        case groups = "fromGroup"
        case variants = "fromGeneric"
        case items = "fromItems"
        case matching = "fromMatching"
    }

    /// Source of the items that don't name one.
    private static let defaultSource = "DMG"

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        guard let key = container.allKeys.first, container.allKeys.count == 1 else {
            throw DecodingError.dataCorrupted(.init(
                codingPath: container.codingPath,
                debugDescription: "Expected one way to choose an item",
            ))
        }

        self = switch key {
        case .groups:
            // {"fromGroup": ["Potion of Resistance"]}
            try .groups(container.decodeUIDsIfPresent(forKey: key, defaultSource: Self.defaultSource))
        case .items:
            // {"fromItems": ["Spell Scroll (Cantrip)|XDMG", "Spell Scroll (Level 1)|XDMG"]}
            try .items(container.decodeUIDsIfPresent(forKey: key, defaultSource: Self.defaultSource))
        case .matching:
            // {"fromMatching": {"rarity": "common"}}
            try .matching(container.decode(MagicItemFilter.self, forKey: key))
        case .variants:
            // {"fromGeneric": ["Mithral Armor|XDMG"]}
            try .variants(container.decodeUIDsIfPresent(forKey: key, defaultSource: Self.defaultSource))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case let .groups(uids): try container.encode(uids.map(\.string), forKey: .groups)
        case let .items(uids): try container.encode(uids.map(\.string), forKey: .items)
        case let .matching(filter): try container.encode(filter, forKey: .matching)
        case let .variants(uids): try container.encode(uids.map(\.string), forKey: .variants)
        }
    }
}
