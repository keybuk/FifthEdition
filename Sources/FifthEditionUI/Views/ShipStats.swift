//
//  ShipStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a ship's stats.
///
/// A ``ShipStats`` view displays the size, capacity, pace, ability scores, and immunities of a ship. The two
/// editions differ only in fonts and capitalization, so there is one view for both.
///
/// ## Styling
/// The ship's name and the title of each stat use the active ``tint(_:)`` color, and inline markup is displayed in
/// the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct ShipStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Ship to display.
    private let ship: Vehicle.Ship

    /// Edition whose format to display the ship in.
    private let edition: Edition

    /// Creates a view of a ship's stats.
    ///
    /// - Parameters:
    ///   - ship: Ship to display.
    ///   - edition: Edition whose format to display the ship in, or `nil` for the edition inferred from the ship.
    public init(ship: Vehicle.Ship, edition: Edition? = nil) {
        self.ship = ship
        self.edition = edition ?? ship.edition
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: edition == .legacy ? 4 : nil) {
            VehicleHeading(name: ship.name, edition: edition)

            if let subtitle {
                subtitle
                    .foregroundStyle(edition == .legacy ? Color.primary : Color.secondary)
                    .italic()
            }

            if ship.capacity != Vehicle.Capacity() {
                Stat("Creature Capacity:", "\(ship.capacity, style: markupStyle, locale: locale)")
            }

            if let cargo = ship.cargo {
                Stat("Cargo Capacity:", "\(cargo, style: markupStyle, locale: locale)")
            }

            if let pace = ship.pace {
                Stat("Travel Pace:", "\(pace, style: markupStyle, locale: locale)")
            }

            if !ship.abilities.isEmpty {
                switch edition {
                case .legacy: LegacyAbilities(ship: ship)
                case .modern: ModernAbilities(ship: ship)
                }
            }

            if !ship.damageVulnerabilities.isEmpty {
                Stat(
                    "Damage Vulnerabilities:",
                    "\(ship.damageVulnerabilities, format: .susceptibles(case: afflictionCase), style: markupStyle, locale: locale)",
                )
            }

            if !ship.damageResistances.isEmpty {
                Stat(
                    "Damage Resistances:",
                    "\(ship.damageResistances, format: .susceptibles(case: afflictionCase), style: markupStyle, locale: locale)",
                )
            }

            if !ship.damageImmunities.isEmpty {
                Stat(
                    "Damage Immunities:",
                    "\(ship.damageImmunities, format: .susceptibles(case: afflictionCase), style: markupStyle, locale: locale)",
                )
            }

            if !ship.conditionImmunities.isEmpty {
                Stat(
                    "Condition Immunities:",
                    "\(ship.conditionImmunities, format: .susceptibles(case: afflictionCase), style: markupStyle, locale: locale)",
                )
            }
        }
        .idealHeight()
    }

    /// How to capitalize the types of damage and conditions.
    private var afflictionCase: Susceptible.FormatStyle.Case {
        switch edition {
        case .legacy: .lowercased
        case .modern: .capitalized
        }
    }

    /// Size of the ship, and where it travels.
    private var subtitle: Text? {
        guard let size = ship.size else { return nil }

        let sizeText = Text("\(size, style: markupStyle, locale: locale)", bundle: .module)
        let sizeAndKind = switch edition {
        case .legacy: Text("\(sizeText) vehicle", bundle: .module)
        case .modern: Text("\(sizeText) Vehicle", bundle: .module)
        }
        let format: Vehicle.Terrain.ListFormatStyle<Set<Vehicle.Terrain>> = .vehicleTerrains(
            memberStyle: .vehicleTerrain(case: edition == .legacy ? .lowercased : .capitalized),
        )
        return switch (ship.terrains.isEmpty, ship.dimensions) {
        case let (false, dimensions?):
            Text(
                "\(sizeAndKind) (\(ship.terrains, format: format, style: markupStyle, locale: locale); \(dimensions, style: markupStyle, locale: locale))",
                bundle: .module,
            )
        case let (true, dimensions?):
            Text("\(sizeAndKind) (\(dimensions, style: markupStyle, locale: locale))", bundle: .module)
        case (false, nil):
            Text(
                "\(sizeAndKind) (\(ship.terrains, format: format, style: markupStyle, locale: locale))",
                bundle: .module,
            )
        case (true, nil): sizeAndKind
        }
    }
}

#Preview("Modern (Forced)") {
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
            ShipStats(ship: ship, edition: .modern)
        }
        .tint(.statBlock)
        .padding()
    }
}

#Preview("Legacy (Forced)") {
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
        }
        .tint(.statBlock)
        .padding()
    }
}
