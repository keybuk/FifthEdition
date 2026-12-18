//
//  Tag.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/25.
//

/// Tag for a notable action of a creature, used for filtering.
public enum ActionTag: String, CaseIterable, Codable, Sendable {
    /// Creature has a breath weapon.
    case breathWeapon = "Breath Weapon"

    /// Creature has the Frightful Presence action.
    case frightfulPresence = "Frightful Presence"

    /// Creature has the Multiattack action.
    case multiattack = "Multiattack"

    /// Creature has the Parry reaction.
    case parry = "Parry"

    /// Creature can change its shape.
    case shapechanger = "Shapechanger"

    /// Creature can swallow its targets.
    case swallow = "Swallow"

    /// Creature can teleport.
    case teleport = "Teleport"

    /// Creature attacks with tentacles.
    case tentacles = "Tentacles"
}

/// Tag for a shape of area or kind of target a spell affects, used for filtering.
public enum AreaTag: String, CaseIterable, Codable, Sendable {
    /// Spell affects a single target.
    case singleTarget

    /// Spell affects multiple targets.
    case multipleTargets

    /// Spell affects a circular area.
    case circle

    /// Spell affects a cone.
    case cone

    /// Spell affects a cube.
    case cube

    /// Spell affects a cylinder.
    case cylinder

    /// Spell affects a hemisphere.
    case hemisphere

    /// Spell affects an emanation from its origin.
    case emanation

    /// Spell affects a line.
    case line

    /// Spell affects a sphere.
    case sphere

    /// Spell affects a square area.
    case square

    /// Spell creates a wall.
    case wall
}

/// Tag for a language a creature knows, used for filtering.
public enum LanguageTag: String, CaseIterable, Codable, Sendable {
    /// Creature knows any languages of its creator's choice.
    case any = "Any (Choose)"

    /// Creature knows all languages.
    case all

    /// Creature understands the languages it knows, but can't speak them.
    case cantSpeakKnownLanguages = "Can't Speak Known Languages"

    /// Creature knows the languages it knew in life.
    case languagesKnownInLife = "Languages Known in Life"

    /// Creature has telepathy.
    case telepathy

    /// Creature knows a language not otherwise listed.
    case other

    /// Creature knows Abyssal.
    case abyssal

    /// Creature knows Aquan.
    case aquan

    /// Creature knows Auran.
    case auran

    /// Creature knows Celestial.
    case celestial

    /// Creature knows Common.
    case common

    /// Creature knows Common Sign Language.
    case commonSignLanguage = "Common Sign Language"

    /// Creature knows Deep Speech.
    case deepSpeech = "Deep Speech"

    /// Creature knows Draconic.
    case draconic

    /// Creature knows Druidic.
    case druidic

    /// Creature knows Dwarvish.
    case dwarvish

    /// Creature knows Elvish.
    case elvish

    /// Creature knows Giant.
    case giant

    /// Creature knows Gith.
    case gith

    /// Creature knows Gnomish.
    case gnomish

    /// Creature knows Goblin.
    case goblin

    /// Creature knows Halfling.
    case halfling

    /// Creature knows Ignan.
    case ignan

    /// Creature knows Infernal.
    case infernal

    /// Creature knows Orc.
    case orc

    /// Creature knows Primordial.
    case primordial

    /// Creature knows Sylvan.
    case sylvan

    /// Creature knows Terran.
    case terran

    /// Creature knows Thieves' Cant.
    case thievesCant = "Thieves' cant"

    /// Creature knows Undercommon.
    case undercommon
}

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

/// Tag for the kind of spellcasting a creature has, used for filtering.
public enum SpellcastingTag: String, CaseIterable, Codable, Sendable {
    /// Creature casts spells using psionics.
    case psionics

    /// Creature casts spells innately.
    case innate

    /// Creature casts spells only in one of its forms.
    case formOnly = "Form Only"

    /// Creature shares its spellcasting with other creatures.
    case shared

    /// Creature casts spells in a way not otherwise listed.
    case other

    /// Creature casts spells from the Artificer spell list.
    case artificer = "Class, Artificer"

    /// Creature casts spells from the Bard spell list.
    case bard = "Class, Bard"

    /// Creature casts spells from the Cleric spell list.
    case cleric = "Class, Cleric"

    /// Creature casts spells from the Druid spell list.
    case druid = "Class, Druid"

    /// Creature casts spells from the Paladin spell list.
    case paladin = "Class, Paladin"

    /// Creature casts spells from the Ranger spell list.
    case ranger = "Class, Ranger"

    /// Creature casts spells from the Sorcerer spell list.
    case sorcerer = "Class, Sorcerer"

    /// Creature casts spells from the Warlock spell list.
    case warlock = "Class, Warlock"

    /// Creature casts spells from the Wizard spell list.
    case wizard = "Class, Wizard"
}

/// Tag for a miscellaneous feature of a spell, used for filtering.
public enum SpellMiscTag: String, CaseIterable, Codable, Sendable {
    /// Spell adds damage to an attack.
    case additionalAttackDamage

    /// Spell grants Advantage.
    case grantsAdvantage

    /// Spell targets allies.
    case targetsAllies

    /// Spell burns objects.
    case burnsObjects

    /// Spell creates Difficult Terrain.
    case difficultTerrain

    /// Spell forces its targets to move.
    case forcedMovement

    /// Spell restores Hit Points.
    case healing

    /// Spell creates light.
    case createsLight

    /// Spell creates sunlight.
    case createsSunlight

    /// Spell modifies Armor Class.
    case modifiesAC

    /// Spell affects objects.
    case affectsObjects

    /// Spell obscures vision.
    case obscuresVision

    /// Spell becomes permanent when cast repeatedly.
    case permanentIfRepeated

    /// Spell has permanent effects.
    case permanentEffects

    /// Spell moves its targets to another plane of existence.
    case planeShifting

    /// Spell has effects determined by a die roll.
    case rollableEffects

    /// Spell has effects that scale with the level of the spell or its caster.
    case scalingEffects

    /// Spell targets more creatures as the level of the spell or its caster increases.
    case scalingTargets

    /// Spell summons a creature.
    case summonsCreature

    /// Spell requires the caster to see its target.
    case requiresSight

    /// Spell grants Temporary Hit Points.
    case grantsTemporaryHitPoints

    /// Spell teleports its targets.
    case teleportation

    /// Spell requires an action to use its effects after casting.
    case usesAction

    /// Spell requires a Bonus Action to use its effects after casting.
    case usesBonusAction

    /// Spell targets willing creatures.
    case targetsWillingCreatures
}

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
