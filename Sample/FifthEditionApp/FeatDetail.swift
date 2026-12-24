//
//  FeatDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the stats and description of a feat, with rolls that can be made.
struct FeatDetail: View {
    /// Feat to display.
    private let feat: Feat

    /// Creates a view of a feat.
    /// - Parameter feat: Feat to display.
    init(feat: Feat) {
        self.feat = feat
    }

    var body: some View {
        VStack(alignment: .leading) {
            FeatStats(feat: feat)
            FeatEntries(feat: feat)
        }
        .statBlockStyle(edition: feat.edition)
    }
}

#Preview {
    ScrollView {
        FeatDetail(feat: Feat(name: "Tough", source: "XPHB", entries: ["Your hit point maximum increases."]))
            .padding()
    }
    .environment(PopoverQueue())
}
