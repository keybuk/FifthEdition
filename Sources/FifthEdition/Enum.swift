//
//  Enum.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/25.
//

public enum ActionTag: String, CaseIterable, Codable, Sendable {
    case breathWeapon = "Breath Weapon"
    case frightfulPresence = "Frightful Presence"
    case multiattack = "Multiattack"
    case parry = "Parry"
    case shapechanger = "Shapechanger"
    case swallow = "Swallow"
    case teleport = "Teleport"
    case tentacles = "Tentacles"
}

public enum LanguageTag: String, CaseIterable, Codable, Sendable {
    case any = "Any (Choose)"
    case all
    case cantSpeakKnownLanguages = "Can't Speak Known Languages"
    case languagesKnownInLife = "Languages Known in Life"
    case telepathy
    case other
    case abyssal
    case aquan
    case auran
    case common
    case celestial
    case commonSignLanguage = "Common Sign Language"
    case dwarvish
    case draconic
    case deepSpeech = "Deep Speech"
    case druidic
    case elvish
    case gnomish
    case giant
    case goblin
    case gith
    case halfling
    case infernal
    case ignan
    case orc
    case primordial
    case sylvan
    case terran
    case thievesCant = "Thieves' cant"
    case undercommon
}

public enum MiscTag: String, CaseIterable, Codable, Sendable {
    case hasAreasOfEffect = "Has Areas of Effect"
    case inflictsCurse = "Inflicts Curse"
    case inflictsDisease = "Inflicts Disease"
    case hasHPReduction = "Has HP Reduction"
    case hasMeleeWeaponAttacks = "Has Weapon Attacks, Melee"
    case hasRangedWeaponAttacks = "Has Weapon Attacks, Ranged"
    case hasRangedAttacks = "Has Attacks, Ranged"
    case hasMeleeAttacks = "Has Attacks, Melee"
    case hasReachAttacks = "Has Reach Attacks"
    case hasMeleeWeapons = "Has Melee Weapons"
    case hasRangedWeapons = "Has Ranged Weapons"
    case hasThrownWeapons = "Has Thrown Weapons"
}

public enum SpellcastingType: String, CaseIterable, Codable, Sendable {
    case psionics
    case innate
    case formOnly = "Form Only"
    case shared
    case other
    case artificer = "Class, Artificer"
    case bard = "Class, Bard"
    case cleric = "Class, Cleric"
    case druid = "Class, Druid"
    case paladin = "Class, Paladin"
    case ranger = "Class, Ranger"
    case sorcerer = "Class, Sorcerer"
    case warlock = "Class, Warlock"
    case wizard = "Class, Wizard"
}

public enum TraitTag: String, CaseIterable, Codable, Sendable {
    case aggressive = "Aggressive"
    case ambusher = "Ambusher"
    case amorphous = "Amorphous"
    case amphibious = "Amphibious"
    case antimagicSusceptibility = "Antimagic Susceptibility"
    case beastOfBurden = "Beast of Burden"
    case brute = "Brute"
    case camouflage = "Camouflage"
    case charge = "Charge"
    case damageAbsorption = "Damage Absorption"
    case deathBurst = "Death Burst"
    case devilsSight = "Devil's Sight"
    case etherealSight = "Ethereal Sight"
    case falseAppearance = "False Appearance"
    case feyAncestry = "Fey Ancestry"
    case flyby = "Flyby"
    case holdBreath = "Hold Breath"
    case illumination = "Illumination"
    case immutableForm = "Immutable Form"
    case incorporealMovement = "Incorporeal Movement"
    case keenSenses = "Keen Senses"
    case legendaryResistances = "Legendary Resistances"
    case lightSensitivity = "Light Sensitivity"
    case magicResistance = "Magic Resistance"
    case magicWeapons = "Magic Weapons"
    case mimicry = "Mimicry"
    case packTactics = "Pack Tactics"
    case pounce = "Pounce"
    case rampage = "Rampage"
    case reckless = "Reckless"
    case regeneration = "Regeneration"
    case rejuvenation = "Rejuvenation"
    case shapechanger = "Shapechanger"
    case siegeMonster = "Siege Monster"
    case sneakAttack = "Sneak Attack"
    case spellImmunity = "Spell Immunity"
    case spiderClimb = "Spider Climb"
    case sunlightSensitivity = "Sunlight Sensitivity"
    case sureFooted = "Sure-Footed"
    case treeStride = "Tree Stride"
    case tunneler = "Tunneler"
    case turnImmunity = "Turn Immunity"
    case turnResistance = "Turn Resistance"
    case undeadFortitude = "Undead Fortitude"
    case unusualNature = "Unusual Nature"
    case waterBreathing = "Water Breathing"
    case webSense = "Web Sense"
    case webWalker = "Web Walker"
}
