//
//  Spells+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

import MemberwiseInit

public extension Spells {
    /// Configuration for decoding spells, and fluff about them, that may be copies of those in another file.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Spells from other files that copies may start from.
        public var spells: CopyDecodingConfiguration<Spell>

        /// Fluff from other files that copies may start from.
        ///
        /// Fluff has no edition, so this doesn't need the edition of any source.
        public var fluff: CopyDecodingConfiguration<Fluff<Spell>> = .init(editions: [:])
    }
}

public extension Spells.DecodingConfiguration {
    /// Creates a configuration that holds no parents.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    init(editions: SourceEditions) {
        self.init(spells: CopyDecodingConfiguration(editions: editions))
    }
}
