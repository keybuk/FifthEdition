//
//  SpelljammerStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a spelljammer's stats.
///
/// A ``SpelljammerStats`` view displays the hull, crew, cargo, size, speed, and cost of a spelljammer. The two
/// editions differ only in fonts and capitalization, so there is one view for both.
///
/// The stats are in two columns, as in the books.
///
/// ## Styling
/// The spelljammer's name and the title of each stat use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct SpelljammerStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Spelljammer to display.
    private let spelljammer: Vehicle.Spelljammer

    /// Edition whose format to display the spelljammer in.
    private let edition: Edition

    /// Creates a view of a spelljammer's stats.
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
        VStack(alignment: .leading, spacing: edition == .legacy ? 4 : nil) {
            VehicleHeading(name: spelljammer.name, edition: edition)

            Grid(alignment: .topLeading, horizontalSpacing: 16, verticalSpacing: 4) {
                GridRow {
                    if let hull = spelljammer.hull, !hull.materials.isEmpty {
                        let materials = hull.materials.formatted(.list(type: .and, width: .narrow).locale(locale))
                        Stat("Armor Class:", "\(hull.armorClass) (\(materials))")
                    } else if let hull = spelljammer.hull {
                        Stat("Armor Class:", "\(hull.armorClass)")
                    } else {
                        Stat("Armor Class:", "—")
                    }
                    if let cargo = spelljammer.cargo {
                        Stat("Cargo:", "\(cargo, style: markupStyle, locale: locale)")
                    } else {
                        Stat("Cargo:", "—")
                    }
                }
                GridRow {
                    if let hull = spelljammer.hull {
                        Stat("Hit Points:", "\(hull.hitPoints.hitPoints)")
                    } else {
                        Stat("Hit Points:", "—")
                    }
                    if let crew = spelljammer.capacity.crew, let note = spelljammer.capacity.crewNote {
                        Stat("Crew:", "\(crew) \(markup: note, style: markupStyle, locale: locale)")
                    } else if let crew = spelljammer.capacity.crew {
                        Stat("Crew:", "\(crew)")
                    } else {
                        Stat("Crew:", "—")
                    }
                }
                GridRow {
                    if let damageThreshold = spelljammer.hull?.hitPoints.damageThreshold {
                        Stat("Damage Threshold:", "\(damageThreshold)")
                    } else {
                        Stat("Damage Threshold:", "—")
                    }
                    if let dimensions = spelljammer.dimensions {
                        Stat(
                            "Keel/Beam:",
                            "\(dimensions, format: .vehicleDimensions(separator: .slash), style: markupStyle, locale: locale)",
                        )
                    } else {
                        Stat("Keel/Beam:", "—")
                    }
                }
                GridRow {
                    if let speeds = spelljammer.speeds, !spelljammer.paces.isEmpty {
                        Stat(
                            "Speed:",
                            "\(speeds, format: .speeds(case: movementCase, walk: .hidden), style: markupStyle, locale: locale) (\(spelljammer.paces, format: .vehiclePaces(case: movementCase), style: markupStyle, locale: locale))",
                        )
                    } else if let speeds = spelljammer.speeds {
                        Stat(
                            "Speed:",
                            "\(speeds, format: .speeds(case: movementCase, walk: .hidden), style: markupStyle, locale: locale)",
                        )
                    } else if !spelljammer.paces.isEmpty {
                        Stat(
                            "Speed:",
                            "\(spelljammer.paces, format: .vehiclePaces(case: movementCase), style: markupStyle, locale: locale)",
                        )
                    } else {
                        Stat("Speed:", "—")
                    }
                    if let cost = spelljammer.cost {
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
        }
        .tint(.statBlock)
        .padding()
    }
}

#Preview("Legacy (Forced)") {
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
            SpelljammerStats(spelljammer: spelljammer, edition: .legacy)
        }
        .tint(.statBlock)
        .padding()
    }
}
