//
//  RuleBrowser.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying a list of rules, with the rule selected.
struct RuleBrowser: View {
    /// Rules to list.
    private let groups: [SourceGroup<Rule>]

    /// Identity of the rule selected.
    @Binding private var selection: UID?

    /// Creates a view of a list of rules.
    /// - Parameters:
    ///   - groups: Rules to list.
    ///   - selection: Identity of the rule selected.
    init(groups: [SourceGroup<Rule>], selection: Binding<UID?>) {
        self.groups = groups
        _selection = selection
    }

    var body: some View {
        ContentBrowser(groups: groups, selection: $selection) { rule in
            ContentRow(rule)
        } detail: { rule in
            RulesDetail(RulesEntry(rule))
        }
    }
}

#Preview {
    @Previewable @State var selection: UID?

    RuleBrowser(groups: [
        SourceGroup(contents: [
            Rule(
                name: "Flanking",
                source: "DMG",
                page: 251,
                type: .optional,
                entries: ["This rule gives combatants a simple way to help each other."],
            ),
        ], name: "Dungeon Master’s Guide (2014)", source: "DMG"),
    ], selection: $selection)
        .environment(Library())
        .environment(Navigation())
}
