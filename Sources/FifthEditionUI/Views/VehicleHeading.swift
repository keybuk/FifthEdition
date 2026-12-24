//
//  VehicleHeading.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a vehicle's name, at the top of its stats.
///
/// The name has the active ``tint(_:)`` color, and the font of the edition.
struct VehicleHeading: View {
    /// Name of the vehicle.
    private let name: String

    /// Edition whose format to display the vehicle in.
    private let edition: Edition

    /// Creates a view of a vehicle's name.
    ///
    /// - Parameters:
    ///   - name: Name of the vehicle.
    ///   - edition: Edition whose format to display the vehicle in.
    init(name: String, edition: Edition) {
        self.name = name
        self.edition = edition
    }

    var body: some View {
        Text("\(name)", bundle: .module)
            .font(.title.lowercaseSmallCaps())
            .fontDesign(edition == .legacy ? .serif : nil)
            .fontWeight(edition == .legacy ? .semibold : .bold)
            .foregroundStyle(.tint)
    }
}

#Preview {
    // Prevent preview text from appearing in string catalog.
    let name = "Sailing Ship"

    ScrollView {
        VStack(alignment: .leading) {
            VehicleHeading(name: name, edition: .modern)
            VehicleHeading(name: name, edition: .legacy)
        }
        .tint(.statBlock)
        .padding()
    }
}
