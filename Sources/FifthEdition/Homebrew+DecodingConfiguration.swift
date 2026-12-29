//
//  Homebrew+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import MemberwiseInit

public extension Homebrew {
    /// Content from other files that may be copied, for decoding ``Homebrew``.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Creatures that may be copied, and templates that copies may apply, by their identifiers.
        public var creatures: CopyDecodingConfiguration<Creature> = .init()

        /// Classes, subclasses, and the features of both, that may be copied, by their identifiers.
        public var classes: Classes.DecodingConfiguration = .init()

        /// Spells that may be copied, by their identifiers.
        public var spells: CopyDecodingConfiguration<Spell> = .init()

        /// Cults and boons that may be copied, by their identifiers.
        public var cultsAndBoons: CultsAndBoons.DecodingConfiguration = .init()

        /// Deities that may be copied, by their identifiers.
        public var deities: CopyDecodingConfiguration<Deity> = .init()

        /// Psionics that may be copied, by their identifiers.
        public var psionics: CopyDecodingConfiguration<Psionic> = .init()

        /// Recipes that may be copied, by their identifiers.
        public var recipes: CopyDecodingConfiguration<Recipe> = .init()

        /// Rewards that may be copied, by their identifiers.
        public var rewards: CopyDecodingConfiguration<Reward> = .init()

        /// Decks and cards that may be copied, by their identifiers.
        public var decks: Decks.DecodingConfiguration = .init()

        /// Bastion facilities that may be copied, by their identifiers.
        public var facilities: CopyDecodingConfiguration<BastionFacility> = .init()
    }
}
