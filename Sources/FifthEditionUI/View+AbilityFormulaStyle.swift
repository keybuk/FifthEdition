//
//  View+AbilityFormulaStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import SwiftUI

public extension EnvironmentValues {
    /// Format style of the formulas for save DCs and attack modifiers.
    @SwiftUI.Entry var abilityFormulaStyle: Entry.AbilityFormula.FormatStyle = .abilityDc()
}

public extension View {
    /// Sets the format style of the formulas for save DCs and attack modifiers within this view.
    ///
    /// The default is the format of 2024 books. To change only the wording, use
    /// ``SwiftUICore/View/abilityFormulaStyle(case:order:possessive:)``.
    ///
    /// The style applies to both kinds of formula. Its `kind` and `locale` are replaced by the kind of the entry and
    /// the locale of the environment.
    ///
    /// - Parameter style: Format style to use.
    func abilityFormulaStyle(_ style: Entry.AbilityFormula.FormatStyle) -> some View {
        environment(\.abilityFormulaStyle, style)
    }

    /// Sets how the formulas for save DCs and attack modifiers are worded within this view.
    ///
    /// The defaults are the format of 2024 books. For that of 2014 books:
    /// ```swift
    /// EntryView(entries)
    ///     .abilityFormulaStyle(case: .lowercased, order: .proficiencyFirst, possessive: .shown)
    /// ```
    ///
    /// - Parameters:
    ///   - case: How to capitalize Proficiency Bonus.
    ///   - order: Order of the modifier and Proficiency Bonus.
    ///   - possessive: Whether the formula is addressed to the reader.
    func abilityFormulaStyle(
        case: Entry.AbilityFormula.FormatStyle.Case = .capitalized,
        order: Entry.AbilityFormula.FormatStyle.Order = .abilityFirst,
        possessive: Entry.AbilityFormula.FormatStyle.Possessive = .hidden,
    ) -> some View {
        abilityFormulaStyle(.abilityDc(case: `case`, order: order, possessive: possessive))
    }
}

extension View {
    /// Sets how the formulas for save DCs and attack modifiers are worded within this view to the format of an edition.
    ///
    /// The style of the environment is kept for the modern edition, since that is the format of the default.
    ///
    /// - Parameter edition: Edition whose format to use.
    func abilityFormulaStyle(edition: Edition) -> some View {
        transformEnvironment(\.abilityFormulaStyle) { style in
            if edition == .legacy {
                style = .abilityDc(case: .lowercased, order: .proficiencyFirst, possessive: .shown)
            }
        }
    }
}
