//
//  TraitTag.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

/// Tag for a notable trait of a creature, used for filtering.
public enum TraitTag: String, CaseIterable, Codable, Sendable {
    /// Creature has the Aggressive trait.
    case aggressive = "Aggressive"

    /// Creature has the Ambusher trait.
    case ambusher = "Ambusher"

    /// Creature has the Amorphous trait.
    case amorphous = "Amorphous"

    /// Creature has the Amphibious trait.
    case amphibious = "Amphibious"

    /// Creature has the Antimagic Susceptibility trait.
    case antimagicSusceptibility = "Antimagic Susceptibility"

    /// Creature has the Beast of Burden trait.
    case beastOfBurden = "Beast of Burden"

    /// Creature has the Brute trait.
    case brute = "Brute"

    /// Creature has the Camouflage trait.
    case camouflage = "Camouflage"

    /// Creature has the Charge trait.
    case charge = "Charge"

    /// Creature has the Damage Absorption trait.
    case damageAbsorption = "Damage Absorption"

    /// Creature has the Death Burst trait.
    case deathBurst = "Death Burst"

    /// Creature has the Devil's Sight trait.
    case devilsSight = "Devil's Sight"

    /// Creature has the Ethereal Sight trait.
    case etherealSight = "Ethereal Sight"

    /// Creature has the False Appearance trait.
    case falseAppearance = "False Appearance"

    /// Creature has the Fey Ancestry trait.
    case feyAncestry = "Fey Ancestry"

    /// Creature has the Flyby trait.
    case flyby = "Flyby"

    /// Creature has the Hold Breath trait.
    case holdBreath = "Hold Breath"

    /// Creature has the Illumination trait.
    case illumination = "Illumination"

    /// Creature has the Immutable Form trait.
    case immutableForm = "Immutable Form"

    /// Creature has the Incorporeal Movement trait.
    case incorporealMovement = "Incorporeal Movement"

    /// Creature has the Keen Senses trait.
    case keenSenses = "Keen Senses"

    /// Creature has the Legendary Resistance trait.
    case legendaryResistances = "Legendary Resistances"

    /// Creature has the Light Sensitivity trait.
    case lightSensitivity = "Light Sensitivity"

    /// Creature has the Magic Resistance trait.
    case magicResistance = "Magic Resistance"

    /// Creature has the Magic Weapons trait.
    case magicWeapons = "Magic Weapons"

    /// Creature has the Mimicry trait.
    case mimicry = "Mimicry"

    /// Creature has the Pack Tactics trait.
    case packTactics = "Pack Tactics"

    /// Creature has the Pounce trait.
    case pounce = "Pounce"

    /// Creature has the Rampage trait.
    case rampage = "Rampage"

    /// Creature has the Reckless trait.
    case reckless = "Reckless"

    /// Creature has the Regeneration trait.
    case regeneration = "Regeneration"

    /// Creature has the Rejuvenation trait.
    case rejuvenation = "Rejuvenation"

    /// Creature has the Shapechanger trait.
    case shapechanger = "Shapechanger"

    /// Creature has the Siege Monster trait.
    case siegeMonster = "Siege Monster"

    /// Creature has the Sneak Attack trait.
    case sneakAttack = "Sneak Attack"

    /// Creature has the Spell Immunity trait.
    case spellImmunity = "Spell Immunity"

    /// Creature has the Spider Climb trait.
    case spiderClimb = "Spider Climb"

    /// Creature has the Sunlight Sensitivity trait.
    case sunlightSensitivity = "Sunlight Sensitivity"

    /// Creature has the Sure-Footed trait.
    case sureFooted = "Sure-Footed"

    /// Creature has the Tree Stride trait.
    case treeStride = "Tree Stride"

    /// Creature has the Tunneler trait.
    case tunneler = "Tunneler"

    /// Creature has the Turn Immunity trait.
    case turnImmunity = "Turn Immunity"

    /// Creature has the Turn Resistance trait.
    case turnResistance = "Turn Resistance"

    /// Creature has the Undead Fortitude trait.
    case undeadFortitude = "Undead Fortitude"

    /// Creature has the Unusual Nature trait.
    case unusualNature = "Unusual Nature"

    /// Creature has the Water Breathing trait.
    case waterBreathing = "Water Breathing"

    /// Creature has the Web Sense trait.
    case webSense = "Web Sense"

    /// Creature has the Web Walker trait.
    case webWalker = "Web Walker"
}
