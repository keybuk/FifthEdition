//
//  Dice+Variable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

public extension Dice {
    /// Value that is not known until the dice are rolled.
    enum Variable: Equatable, Hashable, Sendable {
        /// Proficiency Bonus of the roller.
        case proficiencyBonus

        /// Number the roller is asked for.
        case prompt(Prompt)

        /// Spellcasting ability modifier of the caster of the spell.
        case spellcastingModifier

        /// Class level of the summoner of the creature rolling.
        case summonClassLevel

        /// Level of the spell that summoned the creature rolling.
        case summonSpellLevel
    }
}

extension Dice.Variable {
    /// Variables with a fixed string representation.
    static let named: [Self] = [
        .proficiencyBonus,
        .spellcastingModifier,
        .summonClassLevel,
        .summonSpellLevel,
    ]

    /// Returns the string representation of the variable.
    var string: String {
        switch self {
        case .proficiencyBonus: "PB"
        case let .prompt(prompt): "#$prompt_number:\(prompt.string)$#"
        case .spellcastingModifier: "{{spellcasting_mod}}"
        case .summonClassLevel: "summonClassLevel"
        case .summonSpellLevel: "summonSpellLevel"
        }
    }

    /// Value used for the variable when none has been given.
    var defaultValue: Double {
        if case let .prompt(prompt) = self { Double(prompt.defaultValue ?? 0) } else { 0 }
    }
}

public extension Dice {
    /// Variables the notation depends on.
    var variables: Set<Variable> {
        switch self {
        case let .dice(_, count, _): count.variables
        case let .function(_, value): value.variables
        case .fixed: []
        case let .operation(_, lhs, rhs): lhs.variables.union(rhs.variables)
        case let .variable(variable): [variable]
        }
    }

    /// Returns the notation with variables replaced by their values.
    ///
    /// Variables without a value in `values` are left in place. When rolled, those count as the default value of a
    /// ``Variable/prompt(_:)``, or zero.
    ///
    /// - Parameter values: Value of each variable to replace.
    func resolving(_ values: [Variable: Int]) -> Self {
        switch self {
        case let .dice(die, count, selection):
            .dice(die, count: count.resolving(values), selection: selection)
        case let .function(function, value):
            .function(function, value.resolving(values))
        case .fixed:
            self
        case let .operation(operation, lhs, rhs):
            .operation(operation, lhs.resolving(values), rhs.resolving(values))
        case let .variable(variable):
            values[variable].map { Self.fixed(Double($0)) } ?? self
        }
    }
}
