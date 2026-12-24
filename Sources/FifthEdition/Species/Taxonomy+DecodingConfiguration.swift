//
//  Taxonomy+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Taxonomy {
    /// Configuration for decoding species and subspecies that may be copies of those in another file.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Species from other files that copies may start from, and that subspecies may belong to.
        public var species: CopyDecodingConfiguration<Species> = .init()

        /// Subspecies from other files that copies may start from.
        public var subspecies: CopyDecodingConfiguration<Subspecies> = .init()
    }
}
