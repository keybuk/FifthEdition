//
//  MiscTag+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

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
