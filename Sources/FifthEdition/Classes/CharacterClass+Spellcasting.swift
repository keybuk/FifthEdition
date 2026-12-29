//
//  CharacterClass+Spellcasting.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import MemberwiseInit

public extension CharacterClass {
    /// How a class or subclass casts spells.
    ///
    /// Each array has a number for each level of the class, from 1.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Spellcasting: Equatable, Hashable, Sendable {
        /// How quickly characters gain spell slots.
        public var progression: Progression?

        /// Ability that spells are cast with.
        public var ability: Ability?

        /// Number of cantrips known at each level.
        public var cantripsKnown: [Int] = []

        /// Formula for the number of spells that a character can prepare, such as `<$level$> + <$wis_mod$>`, when it
        /// depends on an ability.
        public var preparedSpellsFormula: String?

        /// Number of spells that a character can prepare at each level.
        public var preparedSpells: [Int] = []

        /// When a character can change the spells they have prepared.
        public var preparedSpellsChange: PreparedSpellsChange?

        /// Number of spells known in total at each level.
        public var spellsKnown: [Int] = []

        /// Number of spells learned at each level that can't be replaced, such as those in a wizard's spellbook.
        public var fixedSpellsKnown: [Int] = []

        /// Whether the spells of ``fixedSpellsKnown`` may be of a lower level than the character could cast.
        public var canFixedSpellsBeLowerLevel: Bool = false

        /// Number of spells of each spell level learned at levels of the class, such as those of a warlock's Mystic
        /// Arcanum.
        ///
        /// The outer keys are levels of the class, and the inner ones those of the spells.
        public var fixedSpellsKnownByLevel: [Int: [Int: Int]] = [:]
    }
}

public extension CharacterClass.Spellcasting {
    /// When a character can change the spells they have prepared.
    enum PreparedSpellsChange: String, CaseIterable, Codable, Sendable {
        /// On gaining a level.
        case level

        /// On finishing a Long Rest.
        case longRest = "restLong"

        /// On finishing a Short Rest.
        case shortRest = "restShort"
    }
}

public extension CharacterClass.Spellcasting {
    /// How quickly characters gain spell slots.
    enum Progression: String, CaseIterable, Codable, Sendable {
        /// As an artificer, which is half as quickly as a full caster, but starting at level 1.
        case artificer

        /// As a full caster, such as a wizard.
        case full

        /// Half as quickly as a full caster, as a paladin does.
        case half = "1/2"

        /// As a warlock, with few slots that are all of the highest level.
        case pact

        /// A third as quickly as a full caster, as an Eldritch Knight does.
        case third = "1/3"
    }
}
