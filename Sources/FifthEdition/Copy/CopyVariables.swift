//
//  CopyVariables.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import MemberwiseInit

/// Values that fill `<$variable$>` placeholders in text a copy adds.
///
/// Templates and copies write variables in the text they add, so that it suits whichever creature they apply to; the
/// creature supplies the values with ``Creature/copyVariables``, and ``TextChange/replaceVariables(_:)`` fills them.
///
/// ```swift
/// let variables = CopyVariables(name: "Wolf", shortName: "the wolf", proficiencyBonus: 2,
///                               abilityModifiers: [.strength: 1])
/// try "<$title_short_name$> bites ({@hit <$to_hit__str$>}).".applying(.replaceVariables(variables))
/// // "The wolf bites ({@hit +3})."
/// ```
///
/// ## Format
/// A variable is written `<$mode$>` or `<$mode__detail$>`:
///
/// | Variable | Value |
/// | --- | --- |
/// | `<$name$>` | ``name`` |
/// | `<$short_name$>` | ``shortName``, such as "the wolf" |
/// | `<$title_short_name$>` | ``shortName`` with its first letter capitalized, such as "The wolf" |
/// | `<$dc__cha$>`, `<$spell_dc__cha$>` | Save DC using an ability: 8, plus its modifier, plus ``proficiencyBonus`` |
/// | `<$to_hit__str$>` | Attack bonus using an ability, signed: its modifier plus ``proficiencyBonus`` |
/// | `<$damage_mod__str$>` | Damage modifier using an ability, ready for a damage formula: " + 3", " - 1", or nothing |
/// | `<$damage_avg__2.5+str$>` | Arithmetic over numbers, ability modifiers and `size_mult`, rounded down |
/// | `<$size_mult$>`, `<$size_mult__2$>` | ``weaponDiceMultiplier``, times any arithmetic, rounded down |
///
/// Abilities are written as their three-letter abbreviations. Arithmetic uses `+`, `-`, `*` and `/`, with `*` and `/`
/// first, and no parentheses. A variable with any other mode is left as it is.
@MemberwiseInit(.public)
public struct CopyVariables: Equatable, Hashable, Sendable {
    /// Name of the creature.
    public var name: String

    /// Short name of the creature, as it appears in text, such as "the wolf".
    public var shortName: String

    /// Proficiency bonus of the creature.
    public var proficiencyBonus: Int

    /// Modifier of each of the creature's abilities; an ability without one counts as 0.
    public var abilityModifiers: [Ability: Int] = [:]

    /// Number of times the dice of a weapon sized for the creature exceed those of a weapon sized for a Medium
    /// creature: 2 for Large, 3 for Huge, 4 for Gargantuan, and otherwise 1.
    public var weaponDiceMultiplier: Int = 1
}

extension CopyVariables {
    /// Returns the value of a variable.
    /// - Parameter variable: Variable, without the `<$` and `$>` around it.
    /// - Returns: Text that replaces the variable, or `nil` when its mode is not known.
    /// - Throws: ``CopyError/invalidVariable(_:)`` when the variable names an ability that does not exist, or its
    ///   arithmetic is not valid.
    func value(of variable: String) throws(CopyError) -> String? {
        // Mode and detail are separated by a double underscore.
        let mode: Substring
        let detail: Substring?
        if let range = variable.firstRange(of: "__") {
            mode = variable[..<range.lowerBound]
            detail = variable[range.upperBound...]
        } else {
            mode = variable[...]
            detail = nil
        }

        switch mode {
        case "name":
            // <$name$>
            return name
        case "short_name":
            // <$short_name$>
            return shortName
        case "title_short_name":
            // <$title_short_name$>
            // Capitalization of English game term not localized.
            return shortName.prefix(1).uppercased() + shortName.dropFirst()
        case "dc", "spell_dc":
            // <$dc__cha$>, <$spell_dc__cha$>
            return try String(8 + modifier(detail, in: variable) + proficiencyBonus)
        case "to_hit":
            // <$to_hit__str$>
            let bonus = try modifier(detail, in: variable) + proficiencyBonus
            return bonus >= 0 ? "+\(String(bonus))" : String(bonus)
        case "damage_mod":
            // <$damage_mod__str$>
            let modifier = try modifier(detail, in: variable)
            return modifier == 0 ? "" : modifier > 0 ? " + \(String(modifier))" : " - \(String(-modifier))"
        case "damage_avg":
            // <$damage_avg__2.5+str$>
            return try String(Int(arithmetic(detail ?? "", in: variable).rounded(.down)))
        case "size_mult":
            // <$size_mult$>, <$size_mult__2$>
            guard let detail else { return String(weaponDiceMultiplier) }
            return try String(Int((Double(weaponDiceMultiplier) * arithmetic(detail, in: variable)).rounded(.down)))
        default:
            return nil
        }
    }

    /// Returns the modifier of the ability that the detail of a variable names.
    /// - Parameters:
    ///   - detail: Abbreviation of the ability, such as `cha`.
    ///   - variable: The whole variable, for the error.
    /// - Returns: Modifier of the ability.
    /// - Throws: ``CopyError/invalidVariable(_:)`` when the detail is not an ability.
    private func modifier(_ detail: Substring?, in variable: String) throws(CopyError) -> Int {
        guard let detail, let ability = Ability(abbreviation: String(detail)) else { throw .invalidVariable(variable) }
        return abilityModifiers[ability] ?? 0
    }

    /// Returns the value of the arithmetic in the detail of a variable.
    /// - Parameters:
    ///   - detail: Arithmetic over numbers, ability abbreviations and `size_mult`.
    ///   - variable: The whole variable, for the error.
    /// - Returns: Value of the arithmetic.
    /// - Throws: ``CopyError/invalidVariable(_:)`` when the arithmetic is not valid.
    private func arithmetic(_ detail: Substring, in variable: String) throws(CopyError) -> Double {
        let values = Ability.allCases.reduce(into: ["size_mult": Double(weaponDiceMultiplier)]) { values, ability in
            values[ability.abbreviation] = Double(abilityModifiers[ability] ?? 0)
        }
        guard let value = Arithmetic(String(detail))?.result(with: values) else { throw .invalidVariable(variable) }
        return value
    }
}
