//
//  Item+Bonus.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension Item {
    /// What a bonus from an item adds to.
    enum Bonus: String, CaseIterable, Codable, Sendable {
        /// To ability checks.
        case abilityChecks = "bonusAbilityCheck"

        /// To Armor Class.
        case armorClass = "bonusAc"

        /// To saving throws to maintain concentration.
        case concentration = "bonusSavingThrowConcentration"

        /// To the proficiency bonus itself.
        case proficiency = "bonusProficiencyBonus"

        /// To saving throws.
        case savingThrows = "bonusSavingThrow"

        /// To the attack rolls of spells.
        case spellAttacks = "bonusSpellAttack"

        /// To the damage of spells.
        case spellDamage = "bonusSpellDamage"

        /// To the DC of saving throws against spells.
        case spellSaveDC = "bonusSpellSaveDc"

        /// To the attack rolls of the weapon, but not its damage.
        case weaponAttacks = "bonusWeaponAttack"

        /// To the damage of critical hits with the weapon.
        case weaponCriticalDamage = "bonusWeaponCritDamage"

        /// To the damage of the weapon, but not its attack rolls.
        case weaponDamage = "bonusWeaponDamage"

        /// To both the attack rolls and the damage of the weapon.
        case weapons = "bonusWeapon"
    }
}
