//
//  VehicleStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a vehicle's stats in the format of its edition.
///
/// A ``VehicleStats`` view displays a vehicle's stats with the view for its kind: ``ShipStats``, ``SpelljammerStats``,
/// ``ElementalAirshipStats``, or ``InfernalWarMachineStats``. A vehicle that is described as a creature or an object is
/// displayed with ``CreatureStats`` or ``ObjectStats``.
///
/// The edition is the one inferred from the vehicle unless another is given, so an app can present every vehicle in
/// the format of one edition:
/// ```swift
/// VehicleStats(vehicle: vehicle, edition: .modern)
/// ```
///
/// ## Styling
/// The vehicle's name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be
/// used to apply the standard coloring to these elements while still using the primary UI color for the values for
/// higher contrast on a display:
/// ```swift
/// VehicleStats(vehicle: vehicle)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct VehicleStats: View {
    /// Vehicle to display.
    private let vehicle: Vehicle

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a vehicle's stats.
    ///
    /// - Parameters:
    ///   - vehicle: Vehicle to display.
    ///   - edition: Edition whose format to display the vehicle in, or `nil` for the edition inferred from the vehicle.
    public init(vehicle: Vehicle, edition: Edition? = nil) {
        self.vehicle = vehicle
        self.edition = edition
    }

    public var body: some View {
        let edition = edition ?? vehicle.inferredEdition
        switch vehicle {
        case let .creature(creature, _): CreatureStats(creature: creature, edition: edition)
        case let .elementalAirship(elementalAirship):
            ElementalAirshipStats(elementalAirship: elementalAirship, edition: edition)
        case let .infernalWarMachine(infernalWarMachine):
            InfernalWarMachineStats(infernalWarMachine: infernalWarMachine, edition: edition)
        case let .object(object, _, _, _, _): ObjectStats(object: object, edition: edition)
        case let .ship(ship): ShipStats(ship: ship, edition: edition)
        case let .spelljammer(spelljammer): SpelljammerStats(spelljammer: spelljammer, edition: edition)
        }
    }
}

#Preview("Inferred (Modern)") {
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
    ))

    ScrollView {
        VehicleStats(vehicle: vehicle)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let vehicle = Vehicle.ship(Ship(
        name: "Sailing Ship",
        source: "GoS",
        reprintedAs: ["Sailing Ship|HB"],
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
    ))

    ScrollView {
        VehicleStats(vehicle: vehicle)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let vehicle = Vehicle.ship(Ship(
        name: "Sailing Ship",
        source: "GoS",
        reprintedAs: ["Sailing Ship|HB"],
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
    ))

    ScrollView {
        VehicleStats(vehicle: vehicle, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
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
    ))

    ScrollView {
        VehicleStats(vehicle: vehicle, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}
