//
//  SpellMiscTag+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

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
