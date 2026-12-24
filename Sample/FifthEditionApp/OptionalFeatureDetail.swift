//
//  OptionalFeatureDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the stats and description of an optional feature, with rolls that can be made.
struct OptionalFeatureDetail: View {
    /// Optional feature to display.
    private let feature: OptionalFeature

    /// Creates a view of an optional feature.
    /// - Parameter feature: Optional feature to display.
    init(feature: OptionalFeature) {
        self.feature = feature
    }

    var body: some View {
        VStack(alignment: .leading) {
            OptionalFeatureStats(feature: feature)
            OptionalFeatureEntries(feature: feature)
        }
        .statBlockStyle(edition: feature.edition)
    }
}

#Preview {
    ScrollView {
        OptionalFeatureDetail(feature: OptionalFeature(
            name: "Devil's Sight",
            source: "PHB",
            entries: ["You can see normally in darkness, both magical and nonmagical."],
        ))
        .padding()
    }
    .environment(PopoverQueue())
}
