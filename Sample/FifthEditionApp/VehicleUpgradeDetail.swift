//
//  VehicleUpgradeDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the stats and description of a vehicle upgrade, with rolls that can be made.
struct VehicleUpgradeDetail: View {
    /// Vehicle upgrade to display.
    private let vehicleUpgrade: VehicleUpgrade

    /// Creates a view of a vehicle upgrade.
    /// - Parameter vehicleUpgrade: Vehicle upgrade to display.
    init(vehicleUpgrade: VehicleUpgrade) {
        self.vehicleUpgrade = vehicleUpgrade
    }

    var body: some View {
        VStack(alignment: .leading) {
            VehicleUpgradeStats(vehicleUpgrade: vehicleUpgrade)
            VehicleUpgradeEntries(vehicleUpgrade: vehicleUpgrade)
        }
        .statBlockStyle(edition: vehicleUpgrade.edition)
    }
}

#Preview {
    ScrollView {
        VehicleUpgradeDetail(vehicleUpgrade: VehicleUpgrade(
            name: "Death Vessel",
            source: "GoS",
            entries: ["The ship is infused with necromantic magic."],
        ))
        .padding()
    }
    .environment(PopoverQueue())
}
