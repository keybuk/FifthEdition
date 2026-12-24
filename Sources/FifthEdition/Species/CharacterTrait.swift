//
//  CharacterTrait.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Trait that a character gains from their species or a feat.
///
/// These say what the text of the content does, so that it can be found by a trait that isn't in its other properties,
/// such as one that only lasts for a while.
public enum CharacterTrait: String, CaseIterable, Codable, Sendable {
    /// Breathes air and water.
    case amphibious = "Amphibious"

    /// Has proficiency with armor.
    case armorProficiency = "Armor Proficiency"

    /// Has immunity to a condition.
    case conditionImmunity = "Condition Immunity"

    /// Has immunity to a type of damage.
    case damageImmunity = "Damage Immunity"

    /// Has resistance to a type of damage.
    case damageResistance = "Damage Resistance"

    /// Carries a dragonmark.
    case dragonmark = "Dragonmark"

    /// Rests in less time, or gains more from it.
    case improvedResting = "Improved Resting"

    /// Knows a language.
    case languageProficiency = "Language Proficiency"

    /// Resists spells and other magical effects.
    case magicResistance = "Magic Resistance"

    /// Member of a species more often met as a monster.
    case monstrousSpecies = "Monstrous Race"

    /// Has hide or scales as good as armor.
    case naturalArmor = "Natural Armor"

    /// Has claws, teeth, or the like, that serve as a weapon.
    case naturalWeapon = "Natural Weapon"

    /// Member of a species meant for characters that the Dungeon Master plays.
    case nonPlayerSpecies = "NPC Race"

    /// Carries, pushes, and lifts as a larger creature does.
    case powerfulBuild = "Powerful Build"

    /// Rolls more dice for a skill.
    case skillBonusDice = "Skill Bonus Dice"

    /// Has proficiency in a skill.
    case skillProficiency = "Skill Proficiency"

    /// Moves faster, or in another way.
    case speed = "Speed"

    /// Is hindered by sunlight.
    case sunlightSensitivity = "Sunlight Sensitivity"

    /// Rolls more dice for a tool.
    case toolBonusDice = "Tool Bonus Dice"

    /// Has proficiency with a tool.
    case toolProficiency = "Tool Proficiency"

    /// Member of a species that is rarely met.
    case uncommonSpecies = "Uncommon Race"

    /// Has proficiency with weapons.
    case weaponProficiency = "Weapon Proficiency"
}
