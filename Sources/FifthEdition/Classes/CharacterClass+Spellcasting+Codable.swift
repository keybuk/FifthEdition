//
//  CharacterClass+Spellcasting+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

extension CharacterClass.Spellcasting: Codable {
    /// These are keys of the class or subclass that casts the spells.
    enum CodingKeys: String, CodingKey {
        case progression = "casterProgression"
        case ability = "spellcastingAbility"
        case cantripsKnown = "cantripProgression"
        case preparedSpellsFormula = "preparedSpells"
        case preparedSpells = "preparedSpellsProgression"
        case preparedSpellsChange
        case spellsKnown = "spellsKnownProgression"
        case fixedSpellsKnown = "spellsKnownProgressionFixed"
        case canFixedSpellsBeLowerLevel = "spellsKnownProgressionFixedAllowLowerLevel"
        case fixedSpellsKnownByLevel = "spellsKnownProgressionFixedByLevel"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        progression = try container.decodeIfPresent(Progression.self, forKey: .progression)
        ability = try container.decodeIfPresent(Ability.self, forKey: .ability, configuration: .abbreviated)
        cantripsKnown = try container.decodeIfPresent([Int].self, forKey: .cantripsKnown) ?? []
        preparedSpellsFormula = try container.decodeIfPresent(String.self, forKey: .preparedSpellsFormula)
        preparedSpells = try container.decodeIfPresent([Int].self, forKey: .preparedSpells) ?? []
        preparedSpellsChange = try container
            .decodeIfPresent(PreparedSpellsChange.self, forKey: .preparedSpellsChange)
        spellsKnown = try container.decodeIfPresent([Int].self, forKey: .spellsKnown) ?? []
        fixedSpellsKnown = try container.decodeIfPresent([Int].self, forKey: .fixedSpellsKnown) ?? []
        canFixedSpellsBeLowerLevel = try container
            .decodeIfPresent(Bool.self, forKey: .canFixedSpellsBeLowerLevel) ?? false
        fixedSpellsKnownByLevel = try container
            .decodeIfPresent([Int: [Int: Int]].self, forKey: .fixedSpellsKnownByLevel) ?? [:]
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(progression, forKey: .progression)
        try container.encodeIfPresent(ability, forKey: .ability, configuration: .abbreviated)
        try container.encodeIfPresent(!cantripsKnown.isEmpty ? cantripsKnown : nil, forKey: .cantripsKnown)
        try container.encodeIfPresent(preparedSpellsFormula, forKey: .preparedSpellsFormula)
        try container.encodeIfPresent(!preparedSpells.isEmpty ? preparedSpells : nil, forKey: .preparedSpells)
        try container.encodeIfPresent(preparedSpellsChange, forKey: .preparedSpellsChange)
        try container.encodeIfPresent(!spellsKnown.isEmpty ? spellsKnown : nil, forKey: .spellsKnown)
        try container.encodeIfPresent(!fixedSpellsKnown.isEmpty ? fixedSpellsKnown : nil, forKey: .fixedSpellsKnown)
        try container.encodeIfPresent(canFixedSpellsBeLowerLevel ? true : nil, forKey: .canFixedSpellsBeLowerLevel)
        try container.encodeIfPresent(
            !fixedSpellsKnownByLevel.isEmpty ? fixedSpellsKnownByLevel : nil,
            forKey: .fixedSpellsKnownByLevel,
        )
    }
}
