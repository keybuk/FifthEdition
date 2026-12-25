//
//  LegacyVehicleUpgradeStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a legacy upgrade's stats.
///
/// A ``LegacyVehicleUpgradeStats`` view displays the type and cost of a legacy upgrade, in the format used in the
/// 2014 5e edition books.
///
/// ## Styling
/// The upgrade's name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be
/// used to apply the standard coloring to these elements while still using the primary UI color for the values for
/// higher contrast on a display:
/// ```swift
/// LegacyVehicleUpgradeStats(vehicleUpgrade: vehicleUpgrade)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct LegacyVehicleUpgradeStats: View {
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
        VStack(alignment: .leading, spacing: 4) {
            Text("\(vehicleUpgrade.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontDesign(.serif)
                .fontWeight(.semibold)
                .foregroundStyle(.tint)

            if !vehicleUpgrade.types.isEmpty {
                Text(
                    "\(vehicleUpgrade.types, format: .vehicleUpgradeTypes(memberStyle: .vehicleUpgradeType(case: .sentence)), style: markupStyle, locale: locale)",
                    bundle: .module,
                )
                .foregroundStyle(Color.primary)
                .italic()
            }

            if let cost = vehicleUpgrade.cost {
                Stat("Cost:", "\(cost, format: .itemCost(case: .lowercased), style: markupStyle, locale: locale)")
            }
        }
        .idealHeight()
    }
}

#Preview {
    let vehicleUpgrade = VehicleUpgrade(
        name: "Death Vessel",
        source: "GoS",
        reprintedAs: ["Death Vessel|HB"],
        types: [.shipHull],
        entries: ["The hull is made from the bones of a leviathan."],
    )

    ScrollView {
        LegacyVehicleUpgradeStats(vehicleUpgrade: vehicleUpgrade)
            .tint(.statBlock)
            .padding()
    }
}
