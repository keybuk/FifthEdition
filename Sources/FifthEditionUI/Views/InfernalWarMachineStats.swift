//
//  InfernalWarMachineStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a war machine's stats.
///
/// An ``InfernalWarMachineStats`` view displays the size, capacity, Armor Class, hit points, speed, ability scores,
/// and immunities of a war machine. The two editions differ only in fonts and capitalization, so there is one view
/// for both.
///
/// ## Styling
/// The war machine's name and the title of each stat use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct InfernalWarMachineStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// War machine to display.
    private let infernalWarMachine: Vehicle.InfernalWarMachine

    /// Edition whose format to display the war machine in.
    private let edition: Edition

    /// Creates a view of a war machine's stats.
    ///
    /// - Parameters:
    ///   - infernalWarMachine: War machine to display.
    ///   - edition: Edition whose format to display the war machine in, or `nil` for the edition inferred from the
    ///     war machine.
    public init(infernalWarMachine: Vehicle.InfernalWarMachine, edition: Edition? = nil) {
        self.infernalWarMachine = infernalWarMachine
        self.edition = edition ?? infernalWarMachine.edition
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: edition == .legacy ? 4 : nil) {
            VehicleHeading(name: infernalWarMachine.name, edition: edition)

            if let subtitle {
                subtitle
                    .foregroundStyle(edition == .legacy ? Color.primary : Color.secondary)
                    .italic()
            }

            if let creatureCapacity = infernalWarMachine.creatureCapacity {
                Stat("Creature Capacity:", "\(creatureCapacity) Medium creatures")
            }

            if let cargo = infernalWarMachine.cargo {
                Stat("Cargo Capacity:", "\(cargo, style: markupStyle, locale: locale)")
            }

            let armorClass = infernalWarMachine.armorClass(isMoving: true)
            let motionlessArmorClass = infernalWarMachine.armorClass(isMoving: false)
            if armorClass == motionlessArmorClass {
                Stat("Armor Class:", "\(armorClass)")
            } else {
                Stat("Armor Class:", "\(armorClass) (\(motionlessArmorClass) while motionless)")
            }

            if let hitPoints = infernalWarMachine.hitPoints {
                Stat("Hit Points:", "\(hitPoints, style: markupStyle, locale: locale)")
            }

            if let speed = infernalWarMachine.speed {
                Stat("Speed:", "\(speed) ft.")
            }

            if !infernalWarMachine.abilities.isEmpty {
                switch edition {
                case .legacy: LegacyAbilities(infernalWarMachine: infernalWarMachine)
                case .modern: ModernAbilities(infernalWarMachine: infernalWarMachine)
                }
            }

            if !infernalWarMachine.damageVulnerabilities.isEmpty {
                Stat(
                    "Damage Vulnerabilities:",
                    "\(infernalWarMachine.damageVulnerabilities, format: .susceptibles(case: afflictionCase), style: markupStyle, locale: locale)",
                )
            }

            if !infernalWarMachine.damageResistances.isEmpty {
                Stat(
                    "Damage Resistances:",
                    "\(infernalWarMachine.damageResistances, format: .susceptibles(case: afflictionCase), style: markupStyle, locale: locale)",
                )
            }

            if !infernalWarMachine.damageImmunities.isEmpty {
                Stat(
                    "Damage Immunities:",
                    "\(infernalWarMachine.damageImmunities, format: .susceptibles(case: afflictionCase), style: markupStyle, locale: locale)",
                )
            }

            if !infernalWarMachine.conditionImmunities.isEmpty {
                Stat(
                    "Condition Immunities:",
                    "\(infernalWarMachine.conditionImmunities, format: .susceptibles(case: afflictionCase), style: markupStyle, locale: locale)",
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

    /// Size of the war machine, and its weight.
    private var subtitle: Text? {
        guard let size = infernalWarMachine.size else { return nil }

        let sizeText = Text("\(size, style: markupStyle, locale: locale)", bundle: .module)
        let sizeAndKind = switch edition {
        case .legacy: Text("\(sizeText) vehicle", bundle: .module)
        case .modern: Text("\(sizeText) Vehicle", bundle: .module)
        }
        return if let weight = infernalWarMachine.weight {
            Text("\(sizeAndKind) (\(weight, style: markupStyle, locale: locale))", bundle: .module)
        } else {
            sizeAndKind
        }
    }
}

#Preview("Modern (Forced)") {
    let infernalWarMachine = Vehicle.InfernalWarMachine(
        name: "Devil's Ride",
        source: "BGDIA",
        size: .large,
        weight: .pounds(500),
        terrains: [.land],
        creatureCapacity: 2,
        cargo: .pounds(100),
        hitPoints: .init(30, damageThreshold: 5, mishapThreshold: 10),
        speed: 120,
        abilities: [
            .strength: 14,
            .dexterity: 18,
            .constitution: 12,
            .intelligence: 0,
            .wisdom: 0,
            .charisma: 0,
        ],
        damageImmunities: [.damage(.fire), .damage(.poison), .damage(.psychic)],
        traits: [.init("Jump", entries: ["The Devil's Ride can jump a distance of up to 60 feet."])],
        actionStations: [.init("Helm (Requires 1 Crew and Grants Half Cover)", entries: ["Drive and steer."])],
        reactions: [.init("Juke", entries: ["The driver can grant the Devil's Ride advantage on a Dexterity save."])],
    )

    ScrollView {
        VStack(alignment: .leading) {
            InfernalWarMachineStats(infernalWarMachine: infernalWarMachine, edition: .modern)
        }
        .tint(.statBlock)
        .padding()
    }
}

#Preview("Legacy (Forced)") {
    let infernalWarMachine = Vehicle.InfernalWarMachine(
        name: "Devil's Ride",
        source: "BGDIA",
        size: .large,
        weight: .pounds(500),
        terrains: [.land],
        creatureCapacity: 2,
        cargo: .pounds(100),
        hitPoints: .init(30, damageThreshold: 5, mishapThreshold: 10),
        speed: 120,
        abilities: [
            .strength: 14,
            .dexterity: 18,
            .constitution: 12,
            .intelligence: 0,
            .wisdom: 0,
            .charisma: 0,
        ],
        damageImmunities: [.damage(.fire), .damage(.poison), .damage(.psychic)],
        traits: [.init("Jump", entries: ["The Devil's Ride can jump a distance of up to 60 feet."])],
        actionStations: [.init("Helm (Requires 1 Crew and Grants Half Cover)", entries: ["Drive and steer."])],
        reactions: [.init("Juke", entries: ["The driver can grant the Devil's Ride advantage on a Dexterity save."])],
    )

    ScrollView {
        VStack(alignment: .leading) {
            InfernalWarMachineStats(infernalWarMachine: infernalWarMachine, edition: .legacy)
        }
        .tint(.statBlock)
        .padding()
    }
}
