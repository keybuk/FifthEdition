//
//  MiscTag.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

/// Tag for a miscellaneous feature of a creature, used for filtering.
public enum MiscTag: String, CaseIterable, Codable, Sendable {
    /// Creature has abilities with an area of effect.
    case hasAreasOfEffect = "Has Areas of Effect"

    /// Creature can inflict a curse.
    case inflictsCurse = "Inflicts Curse"

    /// Creature can inflict a disease.
    case inflictsDisease = "Inflicts Disease"

    /// Creature can reduce a target's Hit Point maximum.
    case hasHPReduction = "Has HP Reduction"

    /// Creature has melee weapon attacks.
    case hasMeleeWeaponAttacks = "Has Weapon Attacks, Melee"

    /// Creature has ranged weapon attacks.
    case hasRangedWeaponAttacks = "Has Weapon Attacks, Ranged"

    /// Creature has melee attacks.
    case hasMeleeAttacks = "Has Attacks, Melee"

    /// Creature has ranged attacks.
    case hasRangedAttacks = "Has Attacks, Ranged"

    /// Creature has attacks with a reach greater than 5 feet.
    case hasReachAttacks = "Has Reach Attacks"

    /// Creature carries melee weapons.
    case hasMeleeWeapons = "Has Melee Weapons"

    /// Creature carries ranged weapons.
    case hasRangedWeapons = "Has Ranged Weapons"

    /// Creature carries thrown weapons.
    case hasThrownWeapons = "Has Thrown Weapons"
}
