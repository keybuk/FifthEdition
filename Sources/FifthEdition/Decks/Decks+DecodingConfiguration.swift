//
//  Decks+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

public extension Decks {
    /// Configuration for decoding decks and cards that may be copies of those in another file.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Decks from other files that copies may start from.
        public var decks: CopyDecodingConfiguration<Deck> = .init()

        /// Cards from other files that copies may start from.
        public var cards: CopyDecodingConfiguration<Card> = .init()
    }
}
