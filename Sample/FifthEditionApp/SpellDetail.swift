//
//  SpellDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the stats and description of a spell, with rolls that can be made.
struct SpellDetail: View {
    /// Spell to display.
    private let spell: Spell

    /// Creates a view of a spell.
    /// - Parameter spell: Spell to display.
    init(spell: Spell) {
        self.spell = spell
    }

    var body: some View {
        VStack(alignment: .leading) {
            SpellStats(spell: spell)
            SpellEntries(spell: spell)
        }
        .rollPopover(dice: \.dice)
        .tint(.statBlock)
    }
}

#Preview {
    ScrollView {
        SpellDetail(spell: Spell(
            name: "Alarm",
            source: "XPHB",
            level: 1,
            school: .abjuration,
            canBeRitual: true,
            castingTime: [ActivationTime(.minute, number: 1)],
            range: EffectRange(.point, distance: .feet(30)),
            components: [.verbal, .somatic, .material("a bell and silver wire")],
            duration: [EffectDuration(.timed(8...8, .hour))],
            entries: ["You set an alarm against intrusion."],
        ))
        .padding()
    }
    .environment(PopoverQueue())
}
