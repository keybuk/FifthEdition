//
//  Creature+CopyVariables.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

public extension Creature {
    /// Values of the variables in text that a copy of the creature adds.
    ///
    /// An ability whose score is special, and a proficiency bonus that is special, count as 0. The weapon dice
    /// multiplier comes from the creature's smallest size.
    var copyVariables: CopyVariables {
        let proficiencyBonus = if case let .bonus(bonus) = proficiencyBonus { bonus } else { 0 }
        let abilityModifiers = Ability.allCases.reduce(into: [Ability: Int]()) { modifiers, ability in
            if case let .modifier(modifier) = self[ability] {
                modifiers[ability] = modifier
            }
        }
        let weaponDiceMultiplier = switch size.sizes.min() {
        case .large: 2
        case .huge: 3
        case .gargantuan: 4
        default: 1
        }
        return CopyVariables(name: name,
                             shortName: shortName,
                             proficiencyBonus: proficiencyBonus,
                             abilityModifiers: abilityModifiers,
                             weaponDiceMultiplier: weaponDiceMultiplier)
    }
}
