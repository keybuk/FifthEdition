//
//  SubclassFeatureDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying a feature of a subclass, with rolls that can be made.
struct SubclassFeatureDetail: View {
    /// Content that the subclass is looked up in.
    @Environment(Library.self) private var library

    /// Feature to display.
    private let feature: SubclassFeature

    /// Creates a view of a feature.
    /// - Parameter feature: Feature to display.
    init(feature: SubclassFeature) {
        self.feature = feature
    }

    var body: some View {
        // A feature doesn't have an edition of its own.
        let edition = library.subclass(feature.subclass)?.edition ?? .modern

        SubclassFeatureView(feature: feature, edition: edition)
            .statBlockStyle(edition: edition)
    }
}

#Preview {
    ScrollView {
        SubclassFeatureDetail(feature: SubclassFeature(
            name: "Frenzy",
            source: "XPHB",
            subclass: "Berserker|Barbarian|XPHB|XPHB",
            level: 3,
            entries: ["You deal extra damage to the first target you hit on your turn."],
        ))
        .padding()
    }
    .environment(Library())
    .environment(PopoverQueue())
}
