//
//  RulesDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying rules, with rolls that can be made.
struct RulesDetail: View {
    /// View of the rules.
    private let rules: RulesEntry

    /// Creates a view of rules.
    /// - Parameter rules: View of the rules to display.
    init(_ rules: RulesEntry) {
        self.rules = rules
    }

    var body: some View {
        rules
            .rollPopover(dice: \.dice)
            .tint(.statBlock)
    }
}

#Preview {
    ScrollView {
        RulesDetail(RulesEntry(Action.Rules(
            name: "Dash",
            source: "XPHB",
            time: [ActivationTime(.action, number: 1)],
            entries: ["You gain extra movement for the current turn."],
        )))
        .padding()
    }
    .environment(PopoverQueue())
}
