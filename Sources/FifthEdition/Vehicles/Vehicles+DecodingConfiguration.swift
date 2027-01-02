//
//  Vehicles+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import MemberwiseInit

public extension Vehicles {
    /// Configuration for decoding vehicles, upgrades to them, and fluff about them, that may be copies of those in
    /// another file.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Vehicles from other files that copies may start from.
        public var vehicles: CopyDecodingConfiguration<Vehicle>

        /// Upgrades from other files that copies may start from.
        public var upgrades: CopyDecodingConfiguration<VehicleUpgrade>

        /// Fluff from other files that copies may start from.
        ///
        /// Fluff has no edition, so this doesn't need the edition of any source.
        public var fluff: CopyDecodingConfiguration<Fluff<Vehicle>> = .init(editions: [:])
    }
}

public extension Vehicles.DecodingConfiguration {
    /// Creates a configuration that holds no parents.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    init(editions: SourceEditions) {
        self.init(
            vehicles: CopyDecodingConfiguration(editions: editions),
            upgrades: CopyDecodingConfiguration(editions: editions),
        )
    }
}
