//
//  EntryAbilityFormula.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI

/// View displaying the formula for a save DC or attack modifier.
///
/// The formula is displayed as a centered line, in the format style set by
/// ``SwiftUICore/View/abilityFormulaStyle(_:)``.
struct EntryAbilityFormula: View {
    /// Format style of the formula, for either kind.
    @Environment(\.abilityFormulaStyle) private var abilityFormulaStyle

    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Formula to display.
    private let formula: Entry.AbilityFormula

    /// What the formula is for.
    private let kind: Entry.AbilityFormula.FormatStyle.Kind

    /// Creates a view displaying the formula for a save DC or attack modifier.
    /// - Parameters:
    ///   - formula: Formula to display.
    ///   - kind: What the formula is for.
    init(_ formula: Entry.AbilityFormula, kind: Entry.AbilityFormula.FormatStyle.Kind) {
        self.formula = formula
        self.kind = kind
    }

    var body: some View {
        Text("\(formula, format: formatStyle, style: markupStyle, locale: locale)", bundle: .module)
            .entriesStyle(.centered)
    }

    /// Format style for the kind of formula.
    private var formatStyle: Entry.AbilityFormula.FormatStyle {
        var formatStyle = abilityFormulaStyle
        formatStyle.kind = kind
        return formatStyle
    }
}

#Preview("Modern") {
    EntryView(
        "Cheese is the source of a rat's magic.",
        .abilityDc(.init(name: "Spell", attributes: [.charisma])),
        .abilityAttackMod(.init(name: "Spell", attributes: [.spellcasting])),
        .abilityDc(.init(name: "Maneuver", attributes: [.strength, .dexterity])),
    )
    .textSelection(.enabled)
    .tint(.statBlock)
    .frame(width: 400)
    .padding()
}

#Preview("Legacy") {
    EntryView(
        "Cheese is the source of a rat's magic.",
        .abilityDc(.init(name: "Spell", attributes: [.charisma])),
        .abilityAttackMod(.init(name: "Spell", attributes: [.spellcasting])),
        .abilityDc(.init(name: "Maneuver", attributes: [.strength, .dexterity])),
    )
    .abilityFormulaStyle(case: .lowercased, order: .proficiencyFirst, possessive: .shown)
    .textSelection(.enabled)
    .tint(.legacyStatBlock)
    .frame(width: 400)
    .padding()
}
