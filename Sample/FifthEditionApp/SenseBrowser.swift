//
//  SenseBrowser.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying a list of senses, with the rules for the sense selected.
struct SenseBrowser: View {
    /// Rules for the senses to list.
    private let groups: [SourceGroup<Sense.Rules>]

    /// Identity of the sense selected.
    @Binding private var selection: UID?

    /// Creates a view of a list of senses.
    /// - Parameters:
    ///   - groups: Rules for the senses to list.
    ///   - selection: Identity of the sense selected.
    init(groups: [SourceGroup<Sense.Rules>], selection: Binding<UID?>) {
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

    SenseBrowser(groups: [
        SourceGroup(contents: [
            Sense.Rules(
                name: "Blindsight",
                source: "XPHB",
                page: 361,
                entries: [
                    "If you have Blindsight, you can see within a specific range without relying on physical sight.",
                ],
            ),
        ], name: "Player’s Handbook (2024)", source: "XPHB"),
    ], selection: $selection)
        .environment(Library())
        .environment(Navigation())
}
