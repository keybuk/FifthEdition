//
//  InfernalWarMachineEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a war machine's traits, action stations, and reactions.
///
/// The books of both editions display them in the same format.
///
/// ## Styling
/// Headings use the active ``tint(_:)`` color, and inline markup is displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``.
public struct InfernalWarMachineEntries: View {
    /// War machine to display.
    private let infernalWarMachine: Vehicle.InfernalWarMachine

    /// Creates a view of a war machine's traits and action stations.
    ///
    /// - Parameters:
    ///   - infernalWarMachine: War machine to display.
    ///   - edition: Edition whose format to display the war machine in; ignored, since both editions use the same
    ///     format.
    public init(infernalWarMachine: Vehicle.InfernalWarMachine, edition _: Edition? = nil) {
        self.infernalWarMachine = infernalWarMachine
    }

    public var body: some View {
        VStack(alignment: .leading) {
            CreatureSection(
                "Traits",
                entries: infernalWarMachine.traits.map { .entries(.init(name: $0.name, entries: $0.entries)) },
            )
            CreatureSection(
                "Action Stations",
                entries: infernalWarMachine.actionStations.map { .entries(.init(name: $0.name, entries: $0.entries)) },
            )
            CreatureSection(
                "Reactions",
                entries: infernalWarMachine.reactions.map { .entries(.init(name: $0.name, entries: $0.entries)) },
            )
        }
        .idealHeight()
        .entryDepth(.inline)
    }
}

#Preview {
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
            InfernalWarMachineEntries(infernalWarMachine: infernalWarMachine)
        }
        .tint(.statBlock)
        .padding()
    }
}
