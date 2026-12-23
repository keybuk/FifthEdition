//
//  DiseaseBrowser.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying a list of diseases, with the rules for the disease selected.
struct DiseaseBrowser: View {
    /// Rules for the diseases to list.
    private let groups: [SourceGroup<Disease.Rules>]

    /// Identity of the disease selected.
    @Binding private var selection: UID?

    /// Creates a view of a list of diseases.
    /// - Parameters:
    ///   - groups: Rules for the diseases to list.
    ///   - selection: Identity of the disease selected.
    init(groups: [SourceGroup<Disease.Rules>], selection: Binding<UID?>) {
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

    DiseaseBrowser(groups: [
        SourceGroup(contents: [
            Disease.Rules(
                name: "Cackle Fever",
                source: "DMG",
                page: 257,
                entries: ["This disease targets humanoids, although gnomes are strangely immune."],
            ),
        ], name: "Dungeon Master’s Guide (2014)", source: "DMG"),
    ], selection: $selection)
        .environment(Library())
        .environment(Navigation())
}
