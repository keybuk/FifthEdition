//
//  Creature+Dice.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

public extension Creature {
    /// Values of the variables in dice notations that the creature has a value for.
    ///
    /// ``Dice/Variable/proficiencyBonus`` is the creature's ``proficiencyBonus``, and is left out when that is
    /// special rules, or the creature has none.
    var diceVariables: [Dice.Variable: Int] {
        if case let .bonus(bonus)? = proficiencyBonus { [.proficiencyBonus: bonus] } else { [:] }
    }

    /// Returns the dice to roll for a roll in the markup of the creature's entries.
    ///
    /// The roll is the value of the `roll` attribute of the text parsed from markup, such as the bonus of an attack
    /// or the dice of its damage. The dice for each kind of roll are:
    ///
    /// | Roll | Dice |
    /// | --- | --- |
    /// | ``MarkupRoll/abilityCheck(ability:score:name:)`` | A d20 plus the modifier of the score. |
    /// | ``MarkupRoll/d20(_:name:)``, ``MarkupRoll/hit(_:name:)``, ``MarkupRoll/initiative(_:)``,
    /// ``MarkupRoll/savingThrow(ability:modifier:name:)``, ``MarkupRoll/skillCheck(skill:modifier:name:)`` | A d20 plus
    /// the modifier. |
    /// | ``MarkupRoll/autoDice(_:name:)``, ``MarkupRoll/damage(_:name:type:)``, ``MarkupRoll/dice(_:name:)`` | The dice
    /// notation. |
    /// | ``MarkupRoll/hitPoints(_:given:)`` | The dice of the hit points. |
    /// | ``MarkupRoll/chance(_:name:success:failure:)`` | A d100, which succeeds on the chance or lower. |
    /// | ``MarkupRoll/coinFlip(name:success:failure:)`` | A d2. |
    /// | ``MarkupRoll/recharge(_:)`` | A d6, which recharges on the value or higher. |
    /// | ``MarkupRoll/spellAttack`` | A d20 plus the spellcasting modifier and proficiency bonus of the creature's
    /// summoner, as variables. |
    ///
    /// Variables in the notation that the creature has a value for are replaced by it, see ``diceVariables``. Any
    /// other variable is left in the notation for the caller to resolve, such as the level of the spell that
    /// summoned the creature.
    ///
    /// Dice that increase with the level of a spell slot have no notation, since a creature has no level to roll
    /// them at, and no stat block has them.
    ///
    /// - Parameter roll: Roll from markup.
    /// - Returns: Dice notation to roll, or `nil` if the roll is a template that has not been filled in, gives
    ///   alternative notations to choose between, or is of dice that increase with level.
    func dice(for roll: MarkupRoll) -> Dice? {
        switch roll {
        // {@ability str 20}
        case let .abilityCheck(_, score, _):
            guard case let .modifier(modifier)? = AbilityModifier(score) else { return nil }
            return Dice(.d20, modifier: modifier)

        // {@d20 -4}, {@hit 5}, {@initiative 2}, {@savingThrow str 5}, {@skillCheck animal_handling 5}
        case let .d20(modifier, _), let .hit(modifier, _), let .initiative(modifier),
             let .savingThrow(_, modifier, _), let .skillCheck(_, modifier, _):
            guard case let .modifier(value) = modifier else { return nil }
            return Dice(.d20, modifier: value)

        // {@autodice 2d10+2}, {@damage 2d6 + 3}, {@dice 1d8 + PB}
        case let .autoDice(dice, _), let .damage(dice, _, _), let .dice(dice, _):
            guard case let .dice(notation) = dice else { return nil }
            return notation.resolving(diceVariables)

        // Dice of the creature's hit points.
        case let .hitPoints(notation, _):
            return notation.resolving(diceVariables)

        // {@scaledamage 1d10|1-7|1d10}, {@scaledice 2d6|1,3,5,7,9|1d6|psi}
        case .leveledDamage, .leveledDice:
            // Creatures don't roll leveled damage or dice directly, since they have no levels.
            return nil

        // {@chance 50}
        case .chance:
            return Dice(.d100)

        // {@coinflip}
        case .coinFlip:
            return Dice(.d2)

        // {@recharge 5}
        case .recharge:
            return Dice(.d6)

        // {@hitYourSpellAttack}
        case .spellAttack:
            // The attack is made with the modifiers of the caster that summoned the creature, not its own.
            return Dice(.d20) + .variable(.spellcastingModifier) + .variable(.proficiencyBonus)
        }
    }
}
