//
//  VehicleEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a vehicle's description.
///
/// A ``VehicleEntries`` view displays the actions, components, and stations of a vehicle, with the view for its
/// kind.
///
/// Together with ``VehicleStats`` it makes a complete vehicle:
/// ```swift
/// VStack(alignment: .leading) {
///     VehicleStats(vehicle: vehicle)
///     VehicleEntries(vehicle: vehicle)
/// }
/// .tint(.statBlock)
/// ```
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct VehicleEntries: View {
    /// Vehicle to display.
    private let vehicle: Vehicle

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a vehicle's description.
    ///
    /// - Parameters:
    ///   - vehicle: Vehicle to display.
    ///   - edition: Edition whose format to display the vehicle in, or `nil` for the edition
    ///     inferred from the vehicle.
    public init(vehicle: Vehicle, edition: Edition? = nil) {
        self.vehicle = vehicle
        self.edition = edition
    }

    public var body: some View {
        let edition = edition ?? vehicle.inferredEdition
        switch vehicle {
        case let .creature(creature, _): CreatureEntries(creature: creature, edition: edition)
        case let .elementalAirship(elementalAirship):
            ElementalAirshipEntries(elementalAirship: elementalAirship, edition: edition)
        case let .infernalWarMachine(infernalWarMachine):
            InfernalWarMachineEntries(infernalWarMachine: infernalWarMachine, edition: edition)
        case let .object(object, _, _, _, _): ObjectEntries(object: object, edition: edition)
        case let .ship(ship): ShipEntries(ship: ship, edition: edition)
        case let .spelljammer(spelljammer): SpelljammerEntries(spelljammer: spelljammer, edition: edition)
        }
    }
}

#Preview {
    let vehicle = Vehicle.ship(Ship(
        name: "Sailing Ship",
        source: "GoS",
        size: .gargantuan,
        dimensions: .init(length: 100, width: 20),
        terrains: [.sea],
        capacity: .init(crew: 30, passengers: 20),
        cargo: .tons(100),
        pace: 5,
        abilities: [
            .strength: 20,
            .dexterity: 7,
            .constitution: 17,
            .intelligence: 0,
            .wisdom: 0,
            .charisma: 0,
        ],
        damageImmunities: [.damage(.poison), .damage(.psychic)],
        hull: .init(armorClass: 15, hitPoints: .init(300, damageThreshold: 15)),
        actions: ["On its turn, the sailing ship can take 3 actions."],
        controls: [.init(
            name: "Helm",
            armorClass: 18,
            hitPoints: .init(50),
            entries: ["Move, with one 90-degree turn."],
        )],
        movements: [
            .init(
                name: "Sails",
                armorClass: 12,
                hitPoints: .init(100, note: "-5 ft. speed per 25 damage taken"),
                speeds: [.init(mode: "water", entries: ["45 ft.; 15 ft. while sailing into the wind."])],
            ),
        ],
        weapons: [
            .init(name: "Ballistas", count: 2, armorClass: 15, hitPoints: .init(50), entries: [
                "{@atk rw} {@hit 6} to hit, range 120/480 ft., one target. {@h}16 ({@damage 3d10}) piercing damage.",
            ]),
        ],
    ))

    ScrollView {
        VStack(alignment: .leading) {
            VehicleStats(vehicle: vehicle)
            VehicleEntries(vehicle: vehicle)
        }
        .tint(.statBlock)
        .padding()
    }
}
