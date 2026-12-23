//
//  SpellBrowser.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import SwiftUI

/// View displaying a list of spells, with the description of the spell selected.
struct SpellBrowser: View {
    /// Spells to list.
    private let groups: [SourceGroup<Spell>]

    /// Identity of the spell selected.
    @Binding private var selection: UID?

    /// Creates a view of a list of spells.
    /// - Parameters:
    ///   - groups: Spells to list.
    ///   - selection: Identity of the spell selected.
    init(groups: [SourceGroup<Spell>], selection: Binding<UID?>) {
        self.groups = groups
        _selection = selection
    }

    var body: some View {
        ContentBrowser(groups: groups, selection: $selection) { spell in
            ContentRow(spell)
        } detail: { spell in
            SpellDetail(spell: spell)
        }
    }
}

#Preview {
    @Previewable @State var selection: UID?

    SpellBrowser(groups: [
        SourceGroup(contents: [
            Spell(
                name: "Alarm",
                source: "XPHB",
                page: 239,
                level: 1,
                school: .abjuration,
                canBeRitual: true,
                castingTime: [ActivationTime(.minute, number: 1)],
                range: EffectRange(.point, distance: .feet(30)),
                components: [.verbal, .somatic, .material("a bell and silver wire")],
                duration: [EffectDuration(.timed(8...8, .hour))],
                entries: ["You set an alarm against intrusion."],
            ),
        ], name: "Player’s Handbook (2024)", source: "XPHB"),
    ], selection: $selection)
        .environment(Library())
        .environment(Navigation())
}
