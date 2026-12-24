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
    /// Content that the legendary group of the creature is looked up in.
    @Environment(Library.self) private var library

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
            CreatureEntries(creature: creature, legendaryGroup: library.legendaryGroup(of: creature))
        }
        .statBlockStyle(edition: creature.edition, dice: creature.dice(for:))
    }
}

#Preview {
    ScrollView {
        CreatureDetail(creature: Creature(name: "Aboleth", source: "XMM", hitPoints: "20d10 + 40"))
            .padding()
    }
    .environment(PopoverQueue())
    .environment(Library())
}
