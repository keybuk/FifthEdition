//
//  StatusBrowser.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying a list of statuses, with the rules for the status selected.
struct StatusBrowser: View {
    /// Rules for the statuses to list.
    private let groups: [SourceGroup<Status.Rules>]

    /// Identity of the status selected.
    @Binding private var selection: UID?

    /// Creates a view of a list of statuses.
    /// - Parameters:
    ///   - groups: Rules for the statuses to list.
    ///   - selection: Identity of the status selected.
    init(groups: [SourceGroup<Status.Rules>], selection: Binding<UID?>) {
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

    StatusBrowser(groups: [
        SourceGroup(contents: [
            Status.Rules(
                name: "Bloodied",
                source: "XPHB",
                page: 362,
                entries: ["A creature is Bloodied while it has half its Hit Points or fewer remaining."],
            ),
        ], name: "Player’s Handbook (2024)", source: "XPHB"),
    ], selection: $selection)
        .environment(Library())
        .environment(Navigation())
}
