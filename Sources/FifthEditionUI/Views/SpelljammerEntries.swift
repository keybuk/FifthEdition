//
//  SpelljammerEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a spelljammer's stations.
///
/// A ``SpelljammerEntries`` view displays each weapon of a spelljammer, with the actions that its crew can take.
///
/// ## Styling
/// Headings use the active ``tint(_:)`` color, and inline markup is displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``.
public struct SpelljammerEntries: View {
    /// Spelljammer to display.
    private let spelljammer: Vehicle.Spelljammer

    /// Edition whose format to display the spelljammer in.
    private let edition: Edition

    /// Creates a view of a spelljammer's stations.
    ///
    /// - Parameters:
    ///   - spelljammer: Spelljammer to display.
    ///   - edition: Edition whose format to display the spelljammer in, or `nil` for the edition inferred from the
    ///     spelljammer.
    public init(spelljammer: Vehicle.Spelljammer, edition: Edition? = nil) {
        self.spelljammer = spelljammer
        self.edition = edition ?? spelljammer.edition
    }

    public var body: some View {
        VStack(alignment: .leading) {
            ForEach(Array(spelljammer.weapons.enumerated()), id: \.offset) { _, station in
                VehicleStationSection(title(of: station), station: station, edition: edition)
            }
        }
        .idealHeight()
    }

    /// Returns the title of a weapon.
    /// - Parameter station: Weapon to return the title of.
    /// - Returns: Name of the weapon, with how many there are and the crew that each needs.
    private func title(of station: Vehicle.Station) -> LocalizedStringKey {
        switch (station.count, station.crew) {
        case let (count?, crew?) where count > 1: "\(count) \(station.name) (Crew: \(crew) each)"
        case let (count?, nil) where count > 1: "\(count) \(station.name)"
        case let (_, crew?): "\(station.name) (Crew: \(crew))"
        case (_, nil): "\(station.name)"
        }
    }
}

#Preview {
    let spelljammer = Vehicle.Spelljammer(
        name: "Bombard",
        source: "AAG",
        dimensions: .init(length: 140, width: 30),
        terrains: [.sea, .space],
        capacity: .init(crew: 12),
        cargo: .tons(150),
        paces: [.fly: 4],
        speeds: [.fly: [.speed(35)]],
        hull: .init(armorClass: 15, materials: ["wood"], hitPoints: .init(300, damageThreshold: 20)),
        cost: .copper(5_000_000),
        weapons: [
            .init(
                name: "Ballistae",
                count: 2,
                crew: 3,
                armorClass: 15,
                hitPoints: 50,
                costs: [.init(.copper(5000), note: "ballista"), .init(.copper(500), note: "bolt")],
                entries: ["It takes 1 action to load a ballista, 1 action to aim it, and 1 action to fire it."],
                actions: [
                    .init("Bolt", entries: ["{@atk rw} {@hit 6} to hit. {@h}16 ({@damage 3d10}) piercing damage."]),
                ],
            ),
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            SpelljammerStats(spelljammer: spelljammer, edition: .modern)
            SpelljammerEntries(spelljammer: spelljammer, edition: .modern)
        }
        .tint(.statBlock)
        .padding()
    }
}
