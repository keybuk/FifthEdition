//
//  Prerequisite+Campaign.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import RawRepresentableOptions

public extension Prerequisite {
    /// Campaign that must be being played.
    @RawRepresentableOptions
    struct Campaign: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Campaigns set on Krynn, during the War of the Lance.
        @Option("Dragonlance") public static var dragonlance: Self

        /// Campaigns set in Eberron, where magic runs the trains.
        @Option("Eberron") public static var eberron: Self

        /// Campaigns set among the planes.
        @Option("Planescape") public static var planescape: Self

        /// Campaigns set in the Domains of Dread.
        @Option("Ravenloft") public static var ravenloft: Self

        /// Campaigns set on Azeroth.
        @Option("World of Warcraft") public static var worldOfWarcraft: Self
    }
}
