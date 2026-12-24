//
//  BackgroundDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the stats and description of a background, with rolls that can be made.
struct BackgroundDetail: View {
    /// Background to display.
    private let background: Background

    /// Creates a view of a background.
    /// - Parameter background: Background to display.
    init(background: Background) {
        self.background = background
    }

    var body: some View {
        VStack(alignment: .leading) {
            BackgroundStats(background: background)
            BackgroundEntries(background: background)
        }
        .statBlockStyle(edition: background.edition)
    }
}

#Preview {
    ScrollView {
        BackgroundDetail(background: Background(
            name: "Acolyte",
            source: "PHB",
            entries: ["You have spent your life in the service of a temple."],
        ))
        .padding()
    }
    .environment(PopoverQueue())
}
