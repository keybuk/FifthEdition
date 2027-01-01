//
//  Taxonomy+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Taxonomy {
    /// Configuration for decoding species, subspecies, and their fluff, that may be copies of those in another file.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Species from other files that copies may start from, and that subspecies may belong to.
        public var species: CopyDecodingConfiguration<Species>

        /// Subspecies from other files that copies may start from.
        public var subspecies: CopyDecodingConfiguration<Subspecies>

        /// Fluff from other files that copies may start from.
        ///
        /// Fluff has no edition, so this doesn't need the edition of any source.
        public var fluff: CopyDecodingConfiguration<Fluff<Species>> = .init(editions: [:])
    }
}

public extension Taxonomy.DecodingConfiguration {
    /// Creates a configuration that holds no parents.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    init(editions: SourceEditions) {
        self.init(
            species: CopyDecodingConfiguration(editions: editions),
            subspecies: CopyDecodingConfiguration(editions: editions),
        )
    }
}
