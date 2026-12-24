//
//  VehicleUpgradeEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying an upgrade's description.
///
/// A ``VehicleUpgradeEntries`` view displays an upgrade's description.
///
/// Together with ``VehicleUpgradeStats`` it makes a complete upgrade:
/// ```swift
/// VStack(alignment: .leading) {
///     VehicleUpgradeStats(vehicleUpgrade: vehicleUpgrade)
///     VehicleUpgradeEntries(vehicleUpgrade: vehicleUpgrade)
/// }
/// .tint(.statBlock)
/// ```
///
/// The books of both editions display an upgrade's description in the same format, so the edition is accepted for
/// consistency with ``VehicleUpgradeStats`` and ignored.
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct VehicleUpgradeEntries: View {
    /// Upgrade to display.
    private let vehicleUpgrade: VehicleUpgrade

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of an upgrade's description.
    ///
    /// - Parameters:
    ///   - vehicleUpgrade: Upgrade to display.
    ///   - edition: Edition whose format to display the upgrade in, or `nil` for the edition
    ///     inferred from the upgrade; ignored, since both editions use the same format.
    public init(vehicleUpgrade: VehicleUpgrade, edition: Edition? = nil) {
        self.vehicleUpgrade = vehicleUpgrade
        self.edition = edition
    }

    public var body: some View {
        EntryView(vehicleUpgrade.entries)
            .padding(.top, 8)
    }
}

#Preview {
    let vehicleUpgrade = VehicleUpgrade(
        name: "Death Vessel",
        source: "GoS",
        types: [.shipHull],
        entries: ["The hull is made from the bones of a leviathan."],
    )

    ScrollView {
        VStack(alignment: .leading) {
            VehicleUpgradeStats(vehicleUpgrade: vehicleUpgrade)
            VehicleUpgradeEntries(vehicleUpgrade: vehicleUpgrade)
        }
        .tint(.statBlock)
        .padding()
    }
}
