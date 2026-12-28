//
//  MarkupRoll+Dice.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition

extension MarkupRoll {
    /// Dice to roll when the roll is not one in the stat block of a creature, or `nil` if there are none or a choice
    /// of them.
    ///
    /// Dice that increase with the level of a spell slot are those added for each level. Use `Creature.dice(for:)` for
    /// rolls in a stat block, which may need the values of the creature.
    var dice: Dice? {
        switch self {
        // {@ability str 20}
        case let .abilityCheck(_, score, _): AbilityModifier(score)?.dice

        // {@damage 8d6}, {@dice 1d4}
        case let .autoDice(.dice(dice), _), let .damage(.dice(dice), _, _), let .dice(.dice(dice), _): dice

        // {@d20 -4}, {@hit 5}, {@initiative 2}, {@savingThrow str 5}, {@skillCheck animal_handling 5}
        case let .d20(modifier, _), let .hit(modifier, _), let .initiative(modifier),
             let .savingThrow(_, modifier, _), let .skillCheck(_, modifier, _): modifier.dice

        // {@scaledamage 8d6|3-9|1d6}, {@scaledice 5d8|2-9|1d8}
        case let .leveledDamage(dice), let .leveledDice(dice): dice.increment

        // {@chance 25}
        case .chance: .dice(.d100)

        default: nil
        }
    }
}

private extension AbilityModifier {
    /// Dice to roll with the modifier, or `nil` if its value isn't known.
    var dice: Dice? {
        if case let .modifier(value) = self { Dice(.d20, modifier: value) } else { nil }
    }
}
