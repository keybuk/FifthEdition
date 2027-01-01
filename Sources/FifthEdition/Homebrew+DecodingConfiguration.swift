//
//  Homebrew+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import MemberwiseInit

public extension Homebrew {
    /// Content from other files that may be copied, for decoding ``Homebrew``.
    ///
    /// Homebrew says which edition its content is for, so the configurations don't need the edition of any source.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Creatures that may be copied, and templates that copies may apply, by their identifiers.
        public var creatures: CopyDecodingConfiguration<Creature> = .init(editions: [:])

        /// Classes, subclasses, and the features of both, that may be copied, by their identifiers.
        public var classes: Classes.DecodingConfiguration = .init(editions: [:])

        /// Spells that may be copied, by their identifiers.
        public var spells: CopyDecodingConfiguration<Spell> = .init(editions: [:])

        /// Cults and boons that may be copied, by their identifiers.
        public var cultsAndBoons: CultsAndBoons.DecodingConfiguration = .init(editions: [:])

        /// Deities that may be copied, by their identifiers.
        public var deities: CopyDecodingConfiguration<Deity> = .init(editions: [:])

        /// Psionics that may be copied, by their identifiers.
        public var psionics: CopyDecodingConfiguration<Psionic> = .init(editions: [:])

        /// Recipes that may be copied, by their identifiers.
        public var recipes: CopyDecodingConfiguration<Recipe> = .init(editions: [:])

        /// Rewards that may be copied, by their identifiers.
        public var rewards: CopyDecodingConfiguration<Reward> = .init(editions: [:])

        /// Decks and cards that may be copied, by their identifiers.
        public var decks: Decks.DecodingConfiguration = .init(editions: [:])

        /// Bastion facilities that may be copied, by their identifiers.
        public var facilities: CopyDecodingConfiguration<BastionFacility> = .init(editions: [:])
    }
}
