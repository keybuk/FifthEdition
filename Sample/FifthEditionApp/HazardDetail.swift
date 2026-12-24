//
//  HazardDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the stats and description of a hazard, with rolls that can be made.
struct HazardDetail: View {
    /// Hazard to display.
    private let hazard: Hazard

    /// Creates a view of a hazard.
    /// - Parameter hazard: Hazard to display.
    init(hazard: Hazard) {
        self.hazard = hazard
    }

    var body: some View {
        VStack(alignment: .leading) {
            HazardStats(hazard: hazard)
            HazardEntries(hazard: hazard)
        }
        .statBlockStyle(edition: hazard.edition)
    }
}

#Preview {
    ScrollView {
        HazardDetail(hazard: Hazard(
            name: "Green Slime",
            source: "XDMG",
            entries: ["This acidic slime devours flesh, organic material, and metal on contact."],
        ))
        .padding()
    }
    .environment(PopoverQueue())
}
