//
//  EquipmentType.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Type of equipment that a player may choose from for a new character.
public enum EquipmentType: String, CaseIterable, Codable, Sendable {
    /// Focus that an arcane spellcaster channels magic through.
    case arcaneFocus = "focusSpellcastingArcane"

    /// Tools of any one craft.
    case artisansTools = "toolArtisan"

    /// Focus that a druid channels magic through.
    case druidicFocus = "focusSpellcastingDruidic"

    /// Dice, cards, or another game.
    case gamingSet = "setGaming"

    /// Heavy armor.
    case heavyArmor = "armorHeavy"

    /// Symbol that a cleric or paladin channels magic through.
    case holySymbol = "focusSpellcastingHoly"

    /// Light armor.
    case lightArmor = "armorLight"

    /// Martial weapon for fighting in melee.
    case martialMeleeWeapon = "weaponMartialMelee"

    /// Martial weapon for fighting at range.
    case martialRangedWeapon = "weaponMartialRanged"

    /// Martial weapon of either kind.
    case martialWeapon = "weaponMartial"

    /// Medium armor.
    case mediumArmor = "armorMedium"

    /// Weapon for fighting in melee.
    case meleeWeapon = "weaponMelee"

    /// Musical instrument.
    case musicalInstrument = "instrumentMusical"

    /// Weapon for fighting at range.
    case rangedWeapon = "weaponRanged"

    /// Simple weapon for fighting in melee.
    case simpleMeleeWeapon = "weaponSimpleMelee"

    /// Simple weapon for fighting at range.
    case simpleRangedWeapon = "weaponSimpleRanged"

    /// Simple weapon of either kind.
    case simpleWeapon = "weaponSimple"

    /// Weapon of any kind.
    case weapon
}

extension EquipmentType: Comparable {
    /// Types have no order of their own, so are ordered by name.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
