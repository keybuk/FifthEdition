//
//  SpellcastingChange+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension SpellcastingChange: Codable {
    enum CodingKeys: String, CodingKey {
        case mode
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let mode = try container.decode(String.self, forKey: .mode)

        // The spells are under the keys a spellcasting entry uses.
        let spellsContainer = try decoder.container(keyedBy: Spellcasting.CodingKeys.self)
        switch mode {
        case "addSpells":
            // {"mode": "addSpells", "will": ["{@spell darkness}"], "spells": {"5": {"spells": [...]}}}
            self = try .append(Spellcasting.decodeSpells(from: spellsContainer))
        case "removeSpells":
            // {"mode": "removeSpells", "spells": {"3": ["{@spell fly}"]}, "daily": {"1e": ["{@spell fear}"]}}
            self = try .remove(Self.decodeCastings(from: spellsContainer))
        case "replaceSpells":
            // {"mode": "replaceSpells", "spells": {"3": [{"replace": "{@spell fly}", "with": "{@spell sending}"}]}}
            self = try .replace(Self.decodeCastings(from: spellsContainer))
        case "replaceName", "replaceTxt", "scalarAddDc", "scalarAddHit":
            // {"mode": "scalarAddHit", "scalar": 2}
            self = try .text(TextChange(from: decoder))
        default:
            throw DecodingError.dataCorruptedError(forKey: .mode,
                                                   in: container,
                                                   debugDescription: "Unknown spellcasting change: \(mode)")
        }
    }

    public func encode(to encoder: any Encoder) throws {
        // The spells are under the keys a spellcasting entry uses.
        var container = encoder.container(keyedBy: CodingKeys.self)
        var spellsContainer = encoder.container(keyedBy: Spellcasting.CodingKeys.self)
        switch self {
        case let .append(spells):
            try container.encode("addSpells", forKey: .mode)
            try Spellcasting.encodeSpells(spells, to: &spellsContainer)
        case let .remove(spells):
            try container.encode("removeSpells", forKey: .mode)
            for (list, castings) in spells where !castings.isEmpty {
                try Spellcasting.encodeCastings(castings, in: list, to: &spellsContainer)
            }
        case let .replace(replacements):
            try container.encode("replaceSpells", forKey: .mode)
            for (list, castings) in replacements where !castings.isEmpty {
                try Spellcasting.encodeCastings(castings, in: list, to: &spellsContainer)
            }
        case let .text(change):
            try change.encode(to: encoder)
        }
    }
}

private extension SpellcastingChange {
    /// Decodes the items of each casting in every list, where slot spells are under their level, without its slots.
    /// - Parameter container: Container of the change.
    /// - Returns: The items of each casting in each list that the change has.
    /// - Throws: `DecodingError` when a list is not valid.
    static func decodeCastings<Item: Decodable>(
        from container: KeyedDecodingContainer<Spellcasting.CodingKeys>,
    ) throws -> [Spellcasting.List: [Spellcasting.Casting: [Item]]] {
        try Spellcasting.List.allCases.reduce(into: [:]) { castings, list in
            guard container.contains(list.codingKey) else { return }
            castings[list] = switch list {
            case .constant, .ritual, .will:
                try [.always: container.decode([Item].self, forKey: list.codingKey)]
            case .charges, .daily, .legendary, .longRest, .monthly, .recharge, .rest, .spells, .weekly, .yearly:
                try Spellcasting.decodeCastings(from: container, in: list)
            }
        }
    }
}
