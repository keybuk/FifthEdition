//
//  ClassFeatureDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying a feature of a class, with rolls that can be made.
struct ClassFeatureDetail: View {
    /// Content that the class is looked up in.
    @Environment(Library.self) private var library

    /// Feature to display.
    private let feature: ClassFeature

    /// Creates a view of a feature.
    /// - Parameter feature: Feature to display.
    init(feature: ClassFeature) {
        self.feature = feature
    }

    var body: some View {
        // A feature doesn't have an edition of its own.
        let edition = library.characterClass(feature.characterClass)?.edition ?? .modern

        ClassFeatureView(feature: feature, edition: edition)
            .statBlockStyle(edition: edition)
    }
}

#Preview {
    ScrollView {
        ClassFeatureDetail(feature: ClassFeature(
            name: "Rage",
            source: "XPHB",
            characterClass: "Barbarian|XPHB",
            level: 1,
            entries: ["You can imbue yourself with a primal power called Rage."],
        ))
        .padding()
    }
    .environment(Library())
    .environment(PopoverQueue())
}
