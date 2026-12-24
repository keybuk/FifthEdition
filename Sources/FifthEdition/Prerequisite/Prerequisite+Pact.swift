//
//  Prerequisite+Pact.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import RawRepresentableOptions

public extension Prerequisite {
    /// Pact that a warlock has made with their patron.
    @RawRepresentableOptions
    struct Pact: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Pact of the Blade, for a weapon.
        @Option("Blade") public static var blade: Self

        /// Pact of the Chain, for a familiar.
        @Option("Chain") public static var chain: Self

        /// Pact of the Talisman, for an amulet.
        @Option("Talisman") public static var talisman: Self

        /// Pact of the Tome, for a book of shadows.
        @Option("Tome") public static var tome: Self
    }
}
