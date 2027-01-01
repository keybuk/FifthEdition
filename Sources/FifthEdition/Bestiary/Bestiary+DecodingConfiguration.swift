//
//  Bestiary+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

import MemberwiseInit

public extension Bestiary {
    /// Configuration for decoding creatures, and fluff about them, that may be copies of those in another file.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Creatures from other files that copies may start from, and templates that they may apply.
        public var creatures: CopyDecodingConfiguration<Creature>

        /// Fluff from other files that copies may start from.
        ///
        /// Fluff has no edition, so this doesn't need the edition of any source.
        public var fluff: CopyDecodingConfiguration<Fluff<Creature>> = .init(editions: [:])
    }
}

public extension Bestiary.DecodingConfiguration {
    /// Creates a configuration that holds no parents or templates.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    init(editions: SourceEditions) {
        self.init(creatures: CopyDecodingConfiguration(editions: editions))
    }
}
