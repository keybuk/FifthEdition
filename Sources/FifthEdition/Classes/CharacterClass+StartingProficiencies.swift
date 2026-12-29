//
//  CharacterClass+StartingProficiencies.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import MemberwiseInit

public extension CharacterClass {
    /// Proficiencies that a class gives to a new character, or to one that gains the class by multiclassing.
    ///
    /// Armor, weapons, and tools are given twice: as the class's traits print them, and by what they are.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct StartingProficiencies: Equatable, Hashable, Sendable {
        /// Armor that the class gives training with, in the order it is printed.
        public var armor: [ArmorTraining] = []

        /// Proficiencies in armor that the class gives, with a set for each choice that the player has.
        public var armorProficiencies: [Proficiencies<ArmorProficiency>] = []

        /// Weapons that the class gives proficiency with, in the order they are printed.
        public var weapons: [WeaponTraining] = []

        /// Proficiencies with weapons that the class gives, with a set for each choice that the player has.
        ///
        /// Few classes have these, since ``weapons`` usually says enough.
        public var weaponProficiencies: [WeaponProficiencies] = []

        /// Tools that the class gives proficiency with, in the order they are printed.
        ///
        /// May contain inline markup, see <doc:Markup>.
        public var tools: [String] = []

        /// Proficiencies with tools that the class gives, with a set for each choice that the player has.
        public var toolProficiencies: [Proficiencies<Tool>] = []

        /// Proficiencies in skills that the class gives.
        public var skills: [Proficiencies<Skill>] = []
    }
}

public extension CharacterClass.StartingProficiencies {
    /// Armor that a class gives training with, as its traits print it.
    enum ArmorTraining: Equatable, Hashable, Sendable {
        /// Every kind of armor in a category.
        case category(ArmorCategory)

        /// Armor of a category that is described by text, usually to limit it.
        ///
        /// The text may contain inline markup, see <doc:Markup>.
        case described(String, category: ArmorCategory)
    }
}

public extension CharacterClass.StartingProficiencies {
    /// Weapons that a class gives proficiency with, as its traits print them.
    enum WeaponTraining: Equatable, Hashable, Sendable {
        /// Every weapon in a category.
        case category(WeaponCategory)

        /// Weapons described by text, such as `{@item longsword|phb|longswords}`.
        ///
        /// The text may contain inline markup, see <doc:Markup>.
        case described(String)

        /// Weapons that the class gives proficiency with only in campaigns that have them, such as `firearms`.
        case optional(String)
    }
}
