//
//  ConditionBrowser.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying a list of conditions, with the rules for the condition selected.
struct ConditionBrowser: View {
    /// Rules for the conditions to list.
    private let groups: [SourceGroup<Condition.Rules>]

    /// Identity of the condition selected.
    @Binding private var selection: UID?

    /// Creates a view of a list of conditions.
    /// - Parameters:
    ///   - groups: Rules for the conditions to list.
    ///   - selection: Identity of the condition selected.
    init(groups: [SourceGroup<Condition.Rules>], selection: Binding<UID?>) {
        self.groups = groups
        _selection = selection
    }

    var body: some View {
        ContentBrowser(groups: groups, selection: $selection) { rules in
            ContentRow(rules)
        } detail: { rules in
            RulesDetail(RulesEntry(rules))
        }
    }
}

#Preview {
    @Previewable @State var selection: UID?

    ConditionBrowser(groups: [
        SourceGroup(contents: [
            Condition.Rules(
                name: "Invisible",
                source: "XPHB",
                page: 370,
                entries: ["While you have the Invisible condition, you experience the following effects."],
            ),
        ], name: "Player’s Handbook (2024)", source: "XPHB"),
    ], selection: $selection)
        .environment(Library())
        .environment(Navigation())
}
