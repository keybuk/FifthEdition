//
//  VehicleDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the stats and description of a vehicle, with rolls that can be made.
struct VehicleDetail: View {
    /// Vehicle to display.
    private let vehicle: Vehicle

    /// Creates a view of a vehicle.
    /// - Parameter vehicle: Vehicle to display.
    init(vehicle: Vehicle) {
        self.vehicle = vehicle
    }

    var body: some View {
        VStack(alignment: .leading) {
            VehicleStats(vehicle: vehicle)
            VehicleEntries(vehicle: vehicle)
        }
        .statBlockStyle(edition: vehicle.edition)
    }
}

#Preview {
    ScrollView {
        VehicleDetail(vehicle: .ship(.init(name: "Galley", source: "GoS")))
            .padding()
    }
    .environment(PopoverQueue())
}
