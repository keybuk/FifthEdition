//
//  BastionFacilityDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the stats and description of a facility of a bastion, with rolls that can be made.
struct BastionFacilityDetail: View {
    /// Facility to display.
    private let facility: BastionFacility

    /// Creates a view of a facility of a bastion.
    /// - Parameter facility: Facility to display.
    init(facility: BastionFacility) {
        self.facility = facility
    }

    var body: some View {
        VStack(alignment: .leading) {
            BastionFacilityStats(facility: facility)
            BastionFacilityEntries(facility: facility)
        }
        .statBlockStyle(edition: facility.edition)
    }
}

#Preview {
    ScrollView {
        BastionFacilityDetail(facility: BastionFacility(
            name: "Garden",
            source: "XDMG",
            type: .special,
            level: 5,
            orders: [.harvest],
            entries: ["A Bastion can have more than one Garden."],
        ))
        .padding()
    }
    .environment(PopoverQueue())
}
