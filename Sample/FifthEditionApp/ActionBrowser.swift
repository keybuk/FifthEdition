//
//  ActionBrowser.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying a list of actions, with the rules for the action selected.
struct ActionBrowser: View {
    /// Rules for the actions to list.
    private let groups: [SourceGroup<Action.Rules>]

    /// Identity of the action selected.
    @Binding private var selection: UID?

    /// Creates a view of a list of actions.
    /// - Parameters:
    ///   - groups: Rules for the actions to list.
    ///   - selection: Identity of the action selected.
    init(groups: [SourceGroup<Action.Rules>], selection: Binding<UID?>) {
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

    ActionBrowser(groups: [
        SourceGroup(contents: [
            Action.Rules(
                name: "Dash",
                source: "XPHB",
                page: 364,
                time: [ActivationTime(.action, number: 1)],
                entries: ["You gain extra movement for the current turn."],
            ),
        ], name: "Player’s Handbook (2024)", source: "XPHB"),
    ], selection: $selection)
        .environment(Library())
        .environment(Navigation())
}
