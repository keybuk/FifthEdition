//
//  CreatureDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the stat block of a creature, with rolls that can be made.
struct CreatureDetail: View {
    /// Creature to display.
    private let creature: Creature

    /// Creates a view of a creature.
    /// - Parameter creature: Creature to display.
    init(creature: Creature) {
        self.creature = creature
    }

    var body: some View {
        VStack(alignment: .leading) {
            CreatureStats(creature: creature)
            CreatureEntries(creature: creature)
        }
        .rollPopover(dice: creature.dice(for:))
        .tint(tint)
    }

    /// Color used for stat blocks by the books of the creature's edition.
    private var tint: Color {
        switch creature.inferredEdition {
        case .legacy: .legacyStatBlock
        case .modern: .statBlock
        }
    }
}

#Preview {
    ScrollView {
        CreatureDetail(creature: Creature(name: "Aboleth", source: "XMM", hitPoints: "20d10 + 40"))
            .padding()
    }
    .environment(PopoverQueue())
}
