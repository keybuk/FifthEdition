//
//  BastionFacilityStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import SwiftUI

/// View displaying a bastion facility's stats.
///
/// A ``BastionFacilityStats`` view displays the name and level of a facility, followed by what a character needs to
/// have it, the space it takes up, its hirelings, and the orders that they follow. The two editions differ only in
/// fonts, spacing, and the color of the level, so there is one view for both.
///
/// ## Styling
/// The facility's name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be used
/// to apply the standard coloring to these elements while still using the primary UI color for the values for higher
/// contrast on a display:
/// ```swift
/// BastionFacilityStats(facility: facility)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct BastionFacilityStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Facility to display.
    private let facility: BastionFacility

    /// Edition whose format to display the facility in.
    private let edition: Edition

    /// Creates a view of a bastion facility's stats.
    ///
    /// - Parameters:
    ///   - facility: Facility to display.
    ///   - edition: Edition whose format to display the facility in, or `nil` for the edition inferred from the
    ///     facility.
    public init(facility: BastionFacility, edition: Edition? = nil) {
        self.facility = facility
        self.edition = edition ?? facility.edition
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: edition == .legacy ? 4 : nil) {
            Text("\(facility.name)", bundle: .module)
                .contentHeading(edition: edition)

            if let level = facility.level {
                Text("Level \(level) Bastion Facility", bundle: .module)
                    .foregroundStyle(edition == .legacy ? Color.primary : Color.secondary)
                    .italic()
            }

            // A special facility says when it has no prerequisite, and a basic facility never has one.
            if !facility.prerequisites.isEmpty {
                Stat("Prerequisite:", "\(facility.prerequisites, style: markupStyle, locale: locale)")
            } else if facility.type != .basic {
                Stat("Prerequisite:", "None")
            }

            if !facility.spaces.isEmpty {
                Stat("Space:", "\(facility.spaces, format: spacesFormat, style: markupStyle, locale: locale)")
            }

            if !facility.hirelings.isEmpty {
                Stat("Hirelings:", "\(facility.hirelings, style: markupStyle, locale: locale)")
            }

            if facility.orders.count == 1 {
                Stat("Order:", "\(facility.orders, style: markupStyle, locale: locale)")
            } else if !facility.orders.isEmpty {
                Stat("Orders:", "\(facility.orders, style: markupStyle, locale: locale)")
            }
        }
        .idealHeight()
    }

    /// Format of the spaces, which for a basic facility are followed by what they cost.
    private var spacesFormat: BastionFacility.Space.ListFormatStyle<Set<BastionFacility.Space>> {
        .bastionFacilitySpaces(
            memberStyle: .bastionFacilitySpace(details: facility.type == .basic ? .shown : .hidden),
        )
    }
}

#Preview("Inferred (Modern)") {
    let facility = BastionFacility(
        name: "Garden",
        source: "XDMG",
        type: .special,
        level: 5,
        spaces: [.roomy, .vast],
        hirelings: [.init(.exact(1), space: .roomy), .init(.exact(2), space: .vast)],
        orders: [.harvest],
    )

    ScrollView {
        BastionFacilityStats(facility: facility)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let facility = BastionFacility(
        name: "Garden",
        source: "XDMG",
        reprintedAs: ["Garden|HB"],
        type: .special,
        level: 5,
        spaces: [.roomy, .vast],
        hirelings: [.init(.exact(1), space: .roomy), .init(.exact(2), space: .vast)],
        orders: [.harvest],
    )

    ScrollView {
        BastionFacilityStats(facility: facility)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let facility = BastionFacility(
        name: "Garden",
        source: "XDMG",
        reprintedAs: ["Garden|HB"],
        type: .special,
        level: 5,
        spaces: [.roomy, .vast],
        hirelings: [.init(.exact(1), space: .roomy), .init(.exact(2), space: .vast)],
        orders: [.harvest],
    )

    ScrollView {
        BastionFacilityStats(facility: facility, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let facility = BastionFacility(
        name: "Garden",
        source: "XDMG",
        type: .special,
        level: 5,
        spaces: [.roomy, .vast],
        hirelings: [.init(.exact(1), space: .roomy), .init(.exact(2), space: .vast)],
        orders: [.harvest],
    )

    ScrollView {
        BastionFacilityStats(facility: facility, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Prerequisite") {
    let facility = BastionFacility(
        name: "Sanctum",
        source: "XDMG",
        type: .special,
        level: 13,
        prerequisites: [Prerequisite(spellcastingFocuses: [.holySymbol, .druidic])],
        spaces: [.roomy],
        hirelings: [.init(.exact(4))],
        orders: [.empower],
    )

    ScrollView {
        BastionFacilityStats(facility: facility)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Several Orders") {
    let facility = BastionFacility(
        name: "Junkyard",
        source: "HB",
        type: .special,
        level: 9,
        spaces: [.vast],
        hirelings: [.init(.atLeast(2))],
        orders: [.craft, .trade],
    )

    ScrollView {
        BastionFacilityStats(facility: facility)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Basic") {
    let facility = BastionFacility(
        name: "Bedroom",
        source: "XDMG",
        type: .basic,
        spaces: [.cramped, .roomy, .vast],
    )

    ScrollView {
        BastionFacilityStats(facility: facility)
            .tint(.statBlock)
            .padding()
    }
}
