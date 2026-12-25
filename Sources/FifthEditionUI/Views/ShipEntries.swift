//
//  ShipEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a ship's actions and components.
///
/// A ``ShipEntries`` view displays the actions that a ship takes, its hull, and each of its components. The books of
/// both editions display them in the same format.
///
/// ## Styling
/// Headings use the active ``tint(_:)`` color, and inline markup is displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``.
public struct ShipEntries: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Ship to display.
    private let ship: Vehicle.Ship

    /// Creates a view of a ship's actions and components.
    ///
    /// - Parameters:
    ///   - ship: Ship to display.
    ///   - edition: Edition whose format to display the ship in; ignored, since both editions use the same format.
    public init(ship: Vehicle.Ship, edition _: Edition? = nil) {
        self.ship = ship
    }

    public var body: some View {
        VStack(alignment: .leading) {
            CreatureSection("Actions", entries: ship.actions)

            if let hull = ship.hull {
                VehicleSection("Hull") {
                    Stat("Armor Class:", "\(hull.armorClass)")
                    Stat("Hit Points:", "\(hull.hitPoints, style: markupStyle, locale: locale)")
                }
            }

            CreatureSection("Traits", entries: ship.traits.map { .entries(.init(name: $0.name, entries: $0.entries)) })

            ForEach(Array(ship.controls.enumerated()), id: \.offset) { _, component in
                ShipComponentSection("Control: \(component.name)", component: component)
            }
            ForEach(Array(ship.movements.enumerated()), id: \.offset) { _, component in
                if component.isControl {
                    ShipComponentSection("Control and Movement: \(component.name)", component: component)
                } else {
                    ShipComponentSection("Movement: \(component.name)", component: component)
                }
            }
            ForEach(Array(ship.weapons.enumerated()), id: \.offset) { _, component in
                if let count = component.count {
                    ShipComponentSection("Weapons: \(component.name) (\(count))", component: component)
                } else {
                    ShipComponentSection("Weapons: \(component.name)", component: component)
                }
            }
            ForEach(Array(ship.otherComponents.enumerated()), id: \.offset) { _, component in
                ShipComponentSection("\(component.name)", component: component)
            }
        }
        .idealHeight()
        .entryDepth(.inline)
    }
}

#Preview {
    let ship = Vehicle.Ship(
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
    )

    ScrollView {
        VStack(alignment: .leading) {
            ShipStats(ship: ship, edition: .legacy)
            ShipEntries(ship: ship)
        }
        .tint(.statBlock)
        .padding()
    }
}
