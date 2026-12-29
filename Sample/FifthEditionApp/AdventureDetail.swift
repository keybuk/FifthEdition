//
//  AdventureDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the details of an adventure.
struct AdventureDetail: View {
    /// Adventure to display.
    private let adventure: Adventure

    /// Creates a view of an adventure.
    /// - Parameter adventure: Adventure to display.
    init(adventure: Adventure) {
        self.adventure = adventure
    }

    var body: some View {
        AdventureStats(adventure: adventure)
            .statBlockStyle(edition: adventure.edition)
    }
}

#Preview {
    ScrollView {
        AdventureDetail(adventure: Adventure(
            name: "Rats in the Cellar",
            id: "RitC",
            source: "RitC",
            group: .homebrew,
            published: .now,
            author: "A Rat",
            level: .range(1...2),
            storyline: .init(rawValue: "Vermin"),
        ))
        .padding()
    }
    .environment(PopoverQueue())
}
