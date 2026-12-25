//
//  ElementalAirshipEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying an airship's stations.
///
/// An ``ElementalAirshipEntries`` view displays each weapon and station of an airship, with the actions that its
/// crew can take.
///
/// ## Styling
/// Headings use the active ``tint(_:)`` color, and inline markup is displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``.
public struct ElementalAirshipEntries: View {
    /// Airship to display.
    private let elementalAirship: Vehicle.ElementalAirship

    /// Edition whose format to display the airship in.
    private let edition: Edition

    /// Creates a view of an airship's stations.
    ///
    /// - Parameters:
    ///   - elementalAirship: Airship to display.
    ///   - edition: Edition whose format to display the airship in, or `nil` for the edition inferred from the
    ///     airship.
    public init(elementalAirship: Vehicle.ElementalAirship, edition: Edition? = nil) {
        self.elementalAirship = elementalAirship
        self.edition = edition ?? elementalAirship.edition
    }

    public var body: some View {
        VStack(alignment: .leading) {
            let stations = elementalAirship.weapons + elementalAirship.stations
            ForEach(Array(stations.enumerated()), id: \.offset) { _, station in
                VehicleStationSection(title(of: station), station: station, edition: edition)
            }
        }
        .idealHeight()
    }

    /// Returns the title of a station.
    /// - Parameter station: Station to return the title of.
    /// - Returns: Name of the station, with how many there are.
    private func title(of station: Vehicle.Station) -> LocalizedStringKey {
        if let count = station.count, count > 1 { "\(station.name) (\(count))" } else { "\(station.name)" }
    }
}

#Preview {
    let elementalAirship = Vehicle.ElementalAirship(
        name: "Lyrandar Skyskiff",
        source: "EFA",
        terrains: [.air],
        capacity: .init(crew: 2, passengers: 2),
        cargo: .tons(0.5),
        paces: [.fly: 7],
        speeds: Speeds([.fly: [.speed(70)]], canHover: true),
        hull: .init(armorClass: 18, hitPoints: .init(150, damageThreshold: 5)),
        cost: .copper(2_000_000),
        stations: [
            .init(name: "Helm", crew: 1, sizes: [.small], armorClass: 15, hitPoints: 20, entries: [
                "One creature can operate this station at a time.",
            ], actions: [.init("Drive", entries: ["The ship moves up to its Fly Speed in any direction."])]),
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            ElementalAirshipStats(elementalAirship: elementalAirship, edition: .modern)
            ElementalAirshipEntries(elementalAirship: elementalAirship, edition: .modern)
        }
        .tint(.statBlock)
        .padding()
    }
}
