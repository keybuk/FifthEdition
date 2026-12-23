//
//  CreatureRow.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import SwiftUI

/// View of a creature in a list, displaying its token, name and page.
struct CreatureRow: View {
    /// Creature to display.
    private let creature: Creature

    /// Creates a view of a creature in a list.
    /// - Parameter creature: Creature to display.
    init(_ creature: Creature) {
        self.creature = creature
    }

    var body: some View {
        HStack {
            TokenImage(creature)
                .frame(width: 32, height: 32)
            ContentRow(creature)
        }
    }
}

#Preview {
    List {
        CreatureRow(Creature(name: "Aarakocra Aeromancer", source: "XMM", page: 10, hasToken: true))
        CreatureRow(Creature(name: "Aboleth", source: "XMM", page: 12, hasToken: true))
    }
}
