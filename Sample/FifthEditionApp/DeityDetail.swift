//
//  DeityDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the stats and description of a deity, with rolls that can be made.
struct DeityDetail: View {
    /// Deity to display.
    private let deity: Deity

    /// Creates a view of a deity.
    /// - Parameter deity: Deity to display.
    init(deity: Deity) {
        self.deity = deity
    }

    var body: some View {
        VStack(alignment: .leading) {
            DeityStats(deity: deity)
            DeityEntries(deity: deity)
        }
        .statBlockStyle(edition: deity.edition)
    }
}

#Preview {
    ScrollView {
        DeityDetail(deity: Deity(
            name: "Tyr",
            title: "God of courage and strategy",
            source: "PHB",
            pantheon: .norse,
            symbol: "Sword",
        ))
        .padding()
    }
    .environment(PopoverQueue())
}
