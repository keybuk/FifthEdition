//
//  Deck+CardReference.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

public extension Deck {
    /// Card that is in a deck.
    @MemberwiseInit(.public)
    struct CardReference: Equatable, Hashable, Sendable {
        /// Identifier of the card.
        @Init(label: "_")
        public var identifier: Card.Identifier

        /// Number of copies of the card.
        public var count: Int = 1

        /// Whether the card goes back into the deck after it is drawn, so that it can be drawn again.
        public var isReplaced: Bool = false
    }
}

extension Deck.CardReference: ExpressibleByStringLiteral {
    /// Initialize ``identifier`` from a string literal, for a single card that isn't replaced.
    public init(stringLiteral value: String) {
        self.init(Card.Identifier(stringLiteral: value))
    }
}
