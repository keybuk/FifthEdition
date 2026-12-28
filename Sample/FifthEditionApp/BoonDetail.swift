//
//  BoonDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the name and description of a boon, with rolls that can be made.
struct BoonDetail: View {
    /// Boon to display.
    private let boon: Boon

    /// Creates a view of a boon.
    /// - Parameter boon: Boon to display.
    init(boon: Boon) {
        self.boon = boon
    }

    var body: some View {
        VStack(alignment: .leading) {
            BoonStats(boon: boon)
            BoonEntries(boon: boon)
        }
        .statBlockStyle(edition: boon.edition)
    }
}

#Preview {
    ScrollView {
        BoonDetail(boon: Boon(
            name: "Demonic Boon of Balor",
            source: "MTF",
            type: .demonic,
            entries: ["Demons of sufficient cunning and power can bestow boons."],
        ))
        .padding()
    }
    .environment(PopoverQueue())
}
