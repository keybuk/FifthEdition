//
//  SpellMiscTag.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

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
