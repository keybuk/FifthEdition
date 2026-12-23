//
//  LanguageBrowser.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying a list of languages, with the rules for the language selected.
struct LanguageBrowser: View {
    /// Rules for the languages to list.
    private let groups: [SourceGroup<Language.Rules>]

    /// Identity of the language selected.
    @Binding private var selection: UID?

    /// Creates a view of a list of languages.
    /// - Parameters:
    ///   - groups: Rules for the languages to list.
    ///   - selection: Identity of the language selected.
    init(groups: [SourceGroup<Language.Rules>], selection: Binding<UID?>) {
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

    LanguageBrowser(groups: [
        SourceGroup(contents: [
            Language.Rules(
                name: "Draconic",
                source: "XPHB",
                page: 37,
                origin: "Dragons",
                script: Script("Draconic"),
                type: .standard,
            ),
        ], name: "Player’s Handbook (2024)", source: "XPHB"),
    ], selection: $selection)
        .environment(Library())
        .environment(Navigation())
}
