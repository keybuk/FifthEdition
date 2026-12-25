//
//  ElementalAirshipStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying an airship's stats.
///
/// An ``ElementalAirshipStats`` view displays the hull, crew, passengers, cargo, speed, and cost of an airship. The
/// two editions differ only in fonts and capitalization, so there is one view for both.
///
/// The stats are in two columns, as in the books.
///
/// ## Styling
/// The airship's name and the title of each stat use the active ``tint(_:)`` color, and inline markup is displayed
/// in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct ElementalAirshipStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Airship to display.
    private let elementalAirship: Vehicle.ElementalAirship

    /// Edition whose format to display the airship in.
    private let edition: Edition

    /// Creates a view of an airship's stats.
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
        VStack(alignment: .leading, spacing: edition == .legacy ? 4 : nil) {
            VehicleHeading(name: elementalAirship.name, edition: edition)

            Grid(alignment: .topLeading, horizontalSpacing: 16, verticalSpacing: 4) {
                GridRow {
                    if let hull = elementalAirship.hull, !hull.materials.isEmpty {
                        let materials = hull.materials.formatted(.list(type: .and, width: .narrow).locale(locale))
                        Stat("Armor Class:", "\(hull.armorClass) (\(materials))")
                    } else if let hull = elementalAirship.hull {
                        Stat("Armor Class:", "\(hull.armorClass)")
                    } else {
                        Stat("Armor Class:", "—")
                    }
                    if let crew = elementalAirship.capacity.crew, let note = elementalAirship.capacity.crewNote {
                        Stat("Crew:", "\(crew) \(markup: note, style: markupStyle, locale: locale)")
                    } else if let crew = elementalAirship.capacity.crew {
                        Stat("Crew:", "\(crew)")
                    } else {
                        Stat("Crew:", "—")
                    }
                }
                GridRow {
                    if let hull = elementalAirship.hull {
                        Stat("Hit Points:", "\(hull.hitPoints.hitPoints)")
                    } else {
                        Stat("Hit Points:", "—")
                    }
                    if let passengers = elementalAirship.capacity.passengers {
                        Stat("Passengers:", "\(passengers)")
                    } else {
                        Stat("Passengers:", "—")
                    }
                }
                GridRow {
                    if let damageThreshold = elementalAirship.hull?.hitPoints.damageThreshold {
                        Stat("Damage Threshold:", "\(damageThreshold)")
                    } else {
                        Stat("Damage Threshold:", "—")
                    }
                    if let cargo = elementalAirship.cargo {
                        Stat("Cargo:", "\(cargo, style: markupStyle, locale: locale)")
                    } else {
                        Stat("Cargo:", "—")
                    }
                }
                GridRow {
                    if let speeds = elementalAirship.speeds, !elementalAirship.paces.isEmpty {
                        Stat(
                            "Speed:",
                            "\(elementalAirship.paces, format: .vehiclePaces(case: movementCase), style: markupStyle, locale: locale) (\(speeds, format: .speeds(case: movementCase, walk: .hidden), style: markupStyle, locale: locale))",
                        )
                    } else if let speeds = elementalAirship.speeds {
                        Stat(
                            "Speed:",
                            "\(speeds, format: .speeds(case: movementCase, walk: .hidden), style: markupStyle, locale: locale)",
                        )
                    } else if !elementalAirship.paces.isEmpty {
                        Stat(
                            "Speed:",
                            "\(elementalAirship.paces, format: .vehiclePaces(case: movementCase), style: markupStyle, locale: locale)",
                        )
                    } else {
                        Stat("Speed:", "—")
                    }
                    if let cost = elementalAirship.cost {
                        Stat(
                            "Cost:",
                            "\(cost, format: .itemCost(case: edition == .legacy ? .lowercased : .uppercased), style: markupStyle, locale: locale)",
                        )
                    } else {
                        Stat("Cost:", "—")
                    }
                }
            }
        }
        .idealHeight()
    }

    /// How to capitalize the movement of the vehicle.
    private var movementCase: Movement.FormatStyle.Case {
        switch edition {
        case .legacy: .lowercased
        case .modern: .capitalized
        }
    }
}

#Preview("Modern (Forced)") {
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
        }
        .tint(.statBlock)
        .padding()
    }
}

#Preview("Legacy (Forced)") {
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
            ElementalAirshipStats(elementalAirship: elementalAirship, edition: .legacy)
        }
        .tint(.statBlock)
        .padding()
    }
}
