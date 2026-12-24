//
//  LegendaryGroupDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the name and description of a legendary group, with rolls that can be made.
struct LegendaryGroupDetail: View {
    /// Legendary group to display.
    private let legendaryGroup: LegendaryGroup

    /// Creates a view of a legendary group.
    /// - Parameter legendaryGroup: Legendary group to display.
    init(legendaryGroup: LegendaryGroup) {
        self.legendaryGroup = legendaryGroup
    }

    var body: some View {
        VStack(alignment: .leading) {
            // The books only print the description under the creatures that have it, so it has no style for its name.
            Text(legendaryGroup.name)
                .font(.title.lowercaseSmallCaps())
                .fontWeight(.bold)
                .foregroundStyle(.tint)

            LegendaryGroupEntries(legendaryGroup: legendaryGroup)
        }
        .statBlockStyle(edition: legendaryGroup.edition)
    }
}

#Preview {
    ScrollView {
        LegendaryGroupDetail(legendaryGroup: LegendaryGroup(
            "Red Dragon",
            source: "MM",
            regionalEffects: ["Small earthquakes are common within 6 miles of the dragon's lair."],
        ))
        .padding()
    }
    .environment(PopoverQueue())
}
