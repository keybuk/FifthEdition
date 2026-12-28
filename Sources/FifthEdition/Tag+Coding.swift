//
//  Tag+Coding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/25.
//

extension AreaTag: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(AreaTag, String)] = [
        (.singleTarget, "ST"),
        (.multipleTargets, "MT"),
        (.circle, "R"),
        (.cone, "N"),
        (.cube, "C"),
        (.cylinder, "Y"),
        (.hemisphere, "H"),
        (.emanation, "E"),
        (.line, "L"),
        (.sphere, "S"),
        (.square, "Q"),
        (.wall, "W"),
    ]
}

extension CharacterOption.OptionType: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(CharacterOption.OptionType, String)] = [
        (.characterSecret, "CS"),
        (.darkGift, "DG"),
        (.optionalFeature, "OF"),
        (.path, "PTH"),
        (.replacementFeature, "RF:B"),
        (.supernaturalGift, "SG"),
    ]
}

extension Damage: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(Damage, String)] = [
        (.acid, "A"),
        (.bludgeoning, "B"),
        (.cold, "C"),
        (.fire, "F"),
        (.force, "O"),
        (.lightning, "L"),
        (.necrotic, "N"),
        (.piercing, "P"),
        (.poison, "I"),
        (.psychic, "Y"),
        (.radiant, "R"),
        (.slashing, "S"),
        (.thunder, "T"),
    ]
}

extension EffectDuration.Unit: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(EffectDuration.Unit, String)] = [
        (.round, "rnd"),
        (.minute, "min"),
        (.hour, "hr"),
    ]
}

extension FeatCategory: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(FeatCategory, String)] = [
        (.darkGift, "DG"),
        (.dragonmark, "D"),
        (.epicBoon, "EB"),
        (.fightingStyle, "FS"),
        (.paladinFightingStyle, "FS:P"),
        (.rangerFightingStyle, "FS:R"),
        (.general, "G"),
        (.origin, "O"),
    ]
}

extension HazardType: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(HazardType, String)] = [
        (.eldritchStorm, "EST"),
        (.environmental, "ENV"),
        (.general, "HAZ"),
        (.generic, "GEN"),
        (.weather, "WTH"),
        (.wilderness, "WLD"),
    ]
}

extension Item.Trait: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(Item.Trait, String)] = [
        (.consumable, "CNS"),
        (.drink, "DRK"),
        (.food, "FOD"),
        (.makesFoodOrWater, "CF/W"),
        (.trinket, "TT"),
    ]
}

extension ItemMastery: TagCoding {
    /// Maps each value to its tag, which is its name.
    public static let tags: [(ItemMastery, String)] = allCases.map { ($0, $0.rawValue) }
}

extension ItemProperty: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(ItemProperty, String)] = [
        (.ammunition, "A"),
        (.burstFire, "BF"),
        (.evolvingItem, "Evo"),
        (.finesse, "F"),
        (.firearmAmmunition, "AF"),
        (.heavy, "H"),
        (.light, "L"),
        (.loading, "LD"),
        (.reach, "R"),
        (.reload, "RLD"),
        (.thrown, "T"),
        (.twoHanded, "2H"),
        (.versatile, "V"),
        (.vestige, "Vst"),
        (.special, "S"),
    ]
}

extension ItemType: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(ItemType, String)] = [
        (.adventuringGear, "G"),
        (.airVehicle, "AIR"),
        (.ammunition, "A"),
        (.artisansTools, "AT"),
        (.artObject, "$A"),
        (.coinage, "$C"),
        (.explosive, "EXP"),
        (.firearmAmmunition, "AF"),
        (.foodAndDrink, "FD"),
        (.gamingSet, "GS"),
        (.gemstone, "$G"),
        (.genericVariant, "GV"),
        (.heavyArmor, "HA"),
        (.instrument, "INS"),
        (.landVehicle, "VEH"),
        (.lightArmor, "LA"),
        (.mediumArmor, "MA"),
        (.meleeWeapon, "M"),
        (.mount, "MNT"),
        (.potion, "P"),
        (.rangedWeapon, "R"),
        (.ring, "RG"),
        (.rod, "RD"),
        (.scroll, "SC"),
        (.shield, "S"),
        (.spaceVehicle, "SPC"),
        (.spellcastingFocus, "SCF"),
        (.tackAndHarness, "TAH"),
        (.tool, "T"),
        (.tradeBar, "TB"),
        (.tradeGood, "TG"),
        (.treasure, "$"),
        (.wand, "WD"),
        (.waterVehicle, "SHP"),
        (.other, "OTH"),
    ]
}

extension LanguageTag: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(LanguageTag, String)] = [
        (.any, "X"),
        (.all, "XX"),
        (.cantSpeakKnownLanguages, "CS"),
        (.languagesKnownInLife, "LF"),
        (.telepathy, "TP"),
        (.other, "OTH"),
        (.abyssal, "AB"),
        (.aquan, "AQ"),
        (.auran, "AU"),
        (.common, "C"),
        (.celestial, "CE"),
        (.commonSignLanguage, "CSL"),
        (.dwarvish, "D"),
        (.draconic, "DR"),
        (.deepSpeech, "DS"),
        (.druidic, "DU"),
        (.elvish, "E"),
        (.gnomish, "G"),
        (.giant, "GI"),
        (.goblin, "GO"),
        (.gith, "GTH"),
        (.halfling, "H"),
        (.infernal, "I"),
        (.ignan, "IG"),
        (.orc, "O"),
        (.primordial, "P"),
        (.sylvan, "S"),
        (.terran, "T"),
        (.thievesCant, "TC"),
        (.undercommon, "U"),
    ]
}

extension MiscTag: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(MiscTag, String)] = [
        (.hasAreasOfEffect, "AOE"),
        (.inflictsCurse, "CUR"),
        (.inflictsDisease, "DIS"),
        (.hasHPReduction, "HPR"),
        (.hasMeleeWeaponAttacks, "MW"),
        (.hasRangedWeaponAttacks, "RW"),
        (.hasMeleeAttacks, "MA"),
        (.hasRangedAttacks, "RA"),
        (.hasReachAttacks, "RCH"),
        (.hasMeleeWeapons, "MLW"),
        (.hasRangedWeapons, "RNG"),
        (.hasThrownWeapons, "THW"),
    ]
}

extension ObjectType: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(ObjectType, String)] = [
        (.generic, "GEN"),
        (.siegeWeapon, "SW"),
        (.unknown, "U"),
    ]
}

extension OptionalFeatureType: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(OptionalFeatureType, String)] = [
        (.alchemicalFormula, "AF"),
        (.arcaneShot, "AS"),
        (.arcaneShotV1, "AS:V1-UA"),
        (.arcaneShotV2, "AS:V2-UA"),
        (.artificerInfusion, "AI"),
        (.bardFightingStyle, "FS:B"),
        (.battleMasterManeuver, "MV:B"),
        (.cavalierManeuver, "MV:C2-UA"),
        (.eldritchInvocation, "EI"),
        (.elementalDiscipline, "ED"),
        (.fighterFightingStyle, "FS:F"),
        (.maneuver, "MV"),
        (.metamagic, "MM"),
        (.onomancyResonant, "OR"),
        (.pactBoon, "PB"),
        (.paladinFightingStyle, "FS:P"),
        (.rangerFightingStyle, "FS:R"),
        (.renownPerk, "RP"),
        (.rune, "RN"),
        (.travelersTrick, "TT"),
        (.other, "OTH"),
    ]
}

extension Psionic.PsionicType: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(Psionic.PsionicType, String)] = [
        (.discipline, "D"),
        (.talent, "T"),
    ]
}

extension Recipe.Diet: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(Recipe.Diet, String)] = [
        (.omnivorous, "X"),
        (.vegan, "V"),
        (.vegetarian, "C"),
    ]
}

extension Sense: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(Sense, String)] = [
        (.blindsight, "B"),
        (.darkvision, "D"),
        (.superiorDarkvision, "SD"),
        (.tremorsense, "T"),
        (.truesight, "U"),
    ]
}

extension SpellAttack: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(SpellAttack, String)] = [
        (.melee, "M"),
        (.ranged, "R"),
        (.other, "O"),
    ]
}

extension SpellcastingTag: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(SpellcastingTag, String)] = [
        (.psionics, "P"),
        (.innate, "I"),
        (.formOnly, "F"),
        (.shared, "S"),
        (.other, "O"),
        (.artificer, "CA"),
        (.bard, "CB"),
        (.cleric, "CC"),
        (.druid, "CD"),
        (.paladin, "CP"),
        (.ranger, "CR"),
        (.sorcerer, "CS"),
        (.warlock, "CL"),
        (.wizard, "CW"),
    ]
}

extension SpellMiscTag: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(SpellMiscTag, String)] = [
        (.additionalAttackDamage, "AAD"),
        (.grantsAdvantage, "ADV"),
        (.targetsAllies, "ALT"),
        (.burnsObjects, "BO"),
        (.difficultTerrain, "DFT"),
        (.forcedMovement, "FMV"),
        (.healing, "HL"),
        (.createsLight, "LGT"),
        (.createsSunlight, "LGTS"),
        (.modifiesAC, "MAC"),
        (.affectsObjects, "OBJ"),
        (.obscuresVision, "OBS"),
        (.permanentIfRepeated, "PIR"),
        (.permanentEffects, "PRM"),
        (.planeShifting, "PS"),
        (.rollableEffects, "RO"),
        (.scalingEffects, "SCL"),
        (.scalingTargets, "SCT"),
        (.summonsCreature, "SMN"),
        (.requiresSight, "SGT"),
        (.grantsTemporaryHitPoints, "THP"),
        (.teleportation, "TP"),
        (.usesAction, "UA"),
        (.usesBonusAction, "UBA"),
        (.targetsWillingCreatures, "WLT"),
    ]
}

extension SpellSchool: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(SpellSchool, String)] = [
        (.abjuration, "A"),
        (.conjuration, "C"),
        (.divination, "D"),
        (.enchantment, "E"),
        (.evocation, "V"),
        (.illusion, "I"),
        (.necromancy, "N"),
        (.transmutation, "T"),
        (.psionic, "P"),
    ]
}

extension TrapType: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(TrapType, String)] = [
        (.complex, "CMPX"),
        (.general, "TRP"),
        (.haunted, "HAUNT"),
        (.magical, "MAG"),
        (.mechanical, "MECH"),
        (.simple, "SMPL"),
    ]
}

extension VehicleUpgradeType: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(VehicleUpgradeType, String)] = [
        (.shipFigurehead, "SHP:F"),
        (.shipHull, "SHP:H"),
        (.shipMiscellaneous, "SHP:O"),
        (.shipMovement, "SHP:M"),
        (.shipWeapon, "SHP:W"),
        (.warMachineArmor, "IWM:A"),
        (.warMachineGadget, "IWM:G"),
        (.warMachineWeapon, "IWM:W"),
    ]
}
