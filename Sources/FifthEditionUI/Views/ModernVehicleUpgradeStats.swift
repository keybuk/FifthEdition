//
//  ModernVehicleUpgradeStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a modern upgrade's stats.
///
/// A ``ModernVehicleUpgradeStats`` view displays the type and cost of a modern upgrade, in the format used in the
/// 2024 5.5e edition books.
///
/// ## Styling
/// The upgrade's name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be
/// used to apply the standard coloring to these elements while still using the primary UI color for the values for
/// higher contrast on a display:
/// ```swift
/// ModernVehicleUpgradeStats(vehicleUpgrade: vehicleUpgrade)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct ModernVehicleUpgradeStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Upgrade to display.
    private let vehicleUpgrade: VehicleUpgrade

    /// Creates a view of an upgrade's stats.
    ///
    /// - Parameter vehicleUpgrade: Upgrade to display.
    public init(vehicleUpgrade: VehicleUpgrade) {
        self.vehicleUpgrade = vehicleUpgrade
    }

    public var body: some View {
        VStack(alignment: .leading) {
            Text("\(vehicleUpgrade.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontWeight(.bold)
                .foregroundStyle(.tint)

            if !vehicleUpgrade.types.isEmpty {
                Text("\(vehicleUpgrade.types, style: markupStyle, locale: locale)", bundle: .module)
                    .foregroundStyle(Color.secondary)
                    .italic()
            }

            if let cost = vehicleUpgrade.cost {
                Stat("Cost:", "\(cost, style: markupStyle, locale: locale)")
            }
        }
        .idealHeight()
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
        ModernVehicleUpgradeStats(vehicleUpgrade: vehicleUpgrade)
            .tint(.statBlock)
            .padding()
    }
}
