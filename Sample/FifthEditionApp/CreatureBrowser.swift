//
//  CreatureBrowser.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import SwiftUI

/// View displaying a list of creatures, with the stat block of the creature selected.
struct CreatureBrowser: View {
    /// Creatures to list.
    private let groups: [SourceGroup<Creature>]

    /// Identity of the creature selected.
    @Binding private var selection: UID?

    /// Creates a view of a list of creatures.
    /// - Parameters:
    ///   - groups: Creatures to list.
    ///   - selection: Identity of the creature selected.
    init(groups: [SourceGroup<Creature>], selection: Binding<UID?>) {
        self.groups = groups
        _selection = selection
    }

    var body: some View {
        ContentBrowser(groups: groups, selection: $selection) { creature in
            HStack {
                TokenImage(creature)
                    .frame(width: 32, height: 32)
                ContentRow(creature)
            }
        } detail: { creature in
            CreatureDetail(creature: creature)
        }
    }
}

#Preview {
    @Previewable @State var selection: UID?

    CreatureBrowser(groups: [
        SourceGroup(contents: [
            Creature(name: "Aarakocra Aeromancer", source: "XMM", page: 10, hasToken: true),
            Creature(name: "Aboleth", source: "XMM", page: 12, hasToken: true),
        ], name: "Monster Manual (2024)", source: "XMM"),
    ], selection: $selection)
        .environment(Library())
        .environment(Navigation())
}
