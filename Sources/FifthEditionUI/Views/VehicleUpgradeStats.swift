//
//  VehicleUpgradeStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying an upgrade's stats in the format of its edition.
///
/// A ``VehicleUpgradeStats`` view displays an upgrade's stats with ``ModernVehicleUpgradeStats`` for the modern 5.5e
/// (2024) edition, or with ``LegacyVehicleUpgradeStats`` for the legacy 5e (2014) edition.
///
/// The edition is the one inferred from the upgrade unless another is given, so an app can present every upgrade in
/// the format of one edition:
/// ```swift
/// VehicleUpgradeStats(vehicleUpgrade: vehicleUpgrade, edition: .modern)
/// ```
///
/// ## Styling
/// The upgrade's name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be
/// used to apply the standard coloring to these elements while still using the primary UI color for the values for
/// higher contrast on a display:
/// ```swift
/// VehicleUpgradeStats(vehicleUpgrade: vehicleUpgrade)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct VehicleUpgradeStats: View {
    /// Upgrade to display.
    private let vehicleUpgrade: VehicleUpgrade

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of an upgrade's stats.
    ///
    /// - Parameters:
    ///   - vehicleUpgrade: Upgrade to display.
    ///   - edition: Edition whose format to display the upgrade in, or `nil` for the edition inferred from the upgrade.
    public init(vehicleUpgrade: VehicleUpgrade, edition: Edition? = nil) {
        self.vehicleUpgrade = vehicleUpgrade
        self.edition = edition
    }

    public var body: some View {
        switch edition ?? vehicleUpgrade.inferredEdition {
        case .legacy: LegacyVehicleUpgradeStats(vehicleUpgrade: vehicleUpgrade)
        case .modern: ModernVehicleUpgradeStats(vehicleUpgrade: vehicleUpgrade)
        }
    }
}

#Preview("Inferred (Modern)") {
    let vehicleUpgrade = VehicleUpgrade(
        name: "Death Vessel",
        source: "GoS",
        types: [.shipHull],
        entries: ["The hull is made from the bones of a leviathan."],
    )

    ScrollView {
        VehicleUpgradeStats(vehicleUpgrade: vehicleUpgrade)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let vehicleUpgrade = VehicleUpgrade(
        name: "Death Vessel",
        source: "GoS",
        reprintedAs: ["Death Vessel|HB"],
        types: [.shipHull],
        entries: ["The hull is made from the bones of a leviathan."],
    )

    ScrollView {
        VehicleUpgradeStats(vehicleUpgrade: vehicleUpgrade)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let vehicleUpgrade = VehicleUpgrade(
        name: "Death Vessel",
        source: "GoS",
        reprintedAs: ["Death Vessel|HB"],
        types: [.shipHull],
        entries: ["The hull is made from the bones of a leviathan."],
    )

    ScrollView {
        VehicleUpgradeStats(vehicleUpgrade: vehicleUpgrade, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let vehicleUpgrade = VehicleUpgrade(
        name: "Death Vessel",
        source: "GoS",
        types: [.shipHull],
        entries: ["The hull is made from the bones of a leviathan."],
    )

    ScrollView {
        VehicleUpgradeStats(vehicleUpgrade: vehicleUpgrade, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}
