//
//  BastionFacilityEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import SwiftUI

/// View displaying a bastion facility's description.
///
/// A ``BastionFacilityEntries`` view displays the description of a facility, which for a special facility says what
/// each of its orders does.
///
/// Together with ``BastionFacilityStats`` it makes a complete facility:
/// ```swift
/// VStack(alignment: .leading) {
///     BastionFacilityStats(facility: facility)
///     BastionFacilityEntries(facility: facility)
/// }
/// .tint(.statBlock)
/// ```
///
/// Both editions display a facility's description in the same format, so the edition is accepted for consistency with
/// ``BastionFacilityStats`` and ignored.
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct BastionFacilityEntries: View {
    /// Facility to display.
    private let facility: BastionFacility

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a bastion facility's description.
    ///
    /// - Parameters:
    ///   - facility: Facility to display.
    ///   - edition: Edition whose format to display the facility in, or `nil` for the edition inferred from the
    ///     facility; ignored, since both editions use the same format.
    public init(facility: BastionFacility, edition: Edition? = nil) {
        self.facility = facility
        self.edition = edition
    }

    public var body: some View {
        EntryView(facility.entries)
            .entryDepth(.inline)
            .padding(.top, 8)
    }
}

#Preview {
    let facility = BastionFacility(
        name: "Garden",
        source: "XDMG",
        type: .special,
        level: 5,
        spaces: [.roomy, .vast],
        hirelings: [.init(.exact(1), space: .roomy), .init(.exact(2), space: .vast)],
        orders: [.harvest],
        entries: [
            "Something grows here, and with luck it is what you planted.",
            .entries(.init(name: "Harvest: Garden Growth", entries: [
                "The hireling gathers items from the garden, which takes 7 days and costs no money.",
            ])),
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            BastionFacilityStats(facility: facility)
            BastionFacilityEntries(facility: facility)
        }
        .tint(.statBlock)
        .padding()
    }
}
