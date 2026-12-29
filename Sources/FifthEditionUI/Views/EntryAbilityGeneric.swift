//
//  EntryAbilityGeneric.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI

/// View displaying a generic ability formula.
///
/// The formula is displayed as a centered line.
struct EntryAbilityGeneric: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Formula to display.
    private let formula: Entry.AbilityGeneric

    /// Creates a view displaying a generic ability formula.
    /// - Parameter formula: Formula to display.
    init(_ formula: Entry.AbilityGeneric) {
        self.formula = formula
    }

    var body: some View {
        Text("\(formula, style: markupStyle, locale: locale)", bundle: .module)
            .entriesStyle(.centered)
    }
}

#Preview {
    EntryView(
        "A rat travels at a pace that depends on the cheese.",
        .abilityGeneric(.init(name: "Miles per hour", entry: "Speed ÷ 10")),
        .abilityGeneric(.init(
            name: "Passive Perception",
            entry: "10 + Wisdom ({@skill Perception|XPHB}) check modifier",
        )),
        .abilityGeneric(.init(name: "Initiative", entry: "10 +", attributes: [.dexterity, .strength])),
        .abilityGeneric(.init(entry: "10 + all modifiers that normally apply to the check")),
    )
    .textSelection(.enabled)
    .tint(.statBlock)
    .frame(width: 400)
    .padding()
}
