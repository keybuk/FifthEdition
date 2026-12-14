//
//  Tag.swift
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

public enum AreaTag: String, CaseIterable, Codable, Sendable {
    case singleTarget
    case multipleTargets
    case circle
    case cone
    case cube
    case cylinder
    case hemisphere
    case emanation
    case line
    case sphere
    case square
    case wall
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
    case celestial
    case common
    case commonSignLanguage = "Common Sign Language"
    case deepSpeech = "Deep Speech"
    case draconic
    case druidic
    case dwarvish
    case elvish
    case giant
    case gith
    case gnomish
    case goblin
    case halfling
    case ignan
    case infernal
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
    case hasMeleeAttacks = "Has Attacks, Melee"
    case hasRangedAttacks = "Has Attacks, Ranged"
    case hasReachAttacks = "Has Reach Attacks"
    case hasMeleeWeapons = "Has Melee Weapons"
    case hasRangedWeapons = "Has Ranged Weapons"
    case hasThrownWeapons = "Has Thrown Weapons"
}

public enum SpellcastingTag: String, CaseIterable, Codable, Sendable {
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

public enum SpellMiscTag: String, CaseIterable, Codable, Sendable {
    case additionalAttackDamage
    case grantsAdvantage
    case targetsAllies
    case burnsObjects
    case difficultTerrain
    case forcedMovement
    case healing
    case createsLight
    case createsSunlight
    case modifiesAC
    case affectsObjects
    case obscuresVision
    case permanentIfRepeated
    case permanentEffects
    case planeShifting
    case rollableEffects
    case scalingEffects
    case scalingTargets
    case summonsCreature
    case requiresSight
    case grantsTemporaryHitPoints
    case teleportation
    case usesAction
    case usesBonusAction
    case targetsWillingCreatures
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
