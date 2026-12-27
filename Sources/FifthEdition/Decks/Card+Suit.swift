//
//  Card+Suit.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import RawRepresentableOptions

public extension Card {
    /// Suit of a card.
    @RawRepresentableOptions
    struct Suit: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Force of personality, as a suit of the tarot.
        @Option("Charisma") public static var charisma: Self

        /// Coins of the tarokka deck, for those who desire them.
        @Option("Coins") public static var coins: Self

        /// Cups of the tarot, used by homebrew.
        @Option("Cups") public static var cups: Self

        /// Glyphs of the tarokka deck, for faith and magic.
        @Option("Glyphs") public static var glyphs: Self

        /// Cards of the tarokka deck that have no other suit.
        @Option("High Deck") public static var highDeck: Self

        /// Reasoning and memory, as a suit of the tarot.
        @Option("Intelligence") public static var intelligence: Self

        /// Drinks, of varying strength.
        @Option("Libations") public static var libations: Self

        /// Cards of the tarot that have no other suit.
        @Option("Major Arcana") public static var majorArcana: Self

        /// Pentacles of the tarot, used by homebrew.
        @Option("Pentacles") public static var pentacles: Self

        /// Something to go with the drinks.
        @Option("Snacks") public static var snacks: Self

        /// Stars of the tarokka deck, for those who study them.
        @Option("Stars") public static var stars: Self

        /// Physical might, as a suit of the tarot.
        @Option("Strength") public static var strength: Self

        /// Dessert.
        @Option("Sweets") public static var sweets: Self

        /// Swords of the tarokka deck, for those who live by them.
        ///
        /// Also a suit of the tarot, used by homebrew.
        @Option("Swords") public static var swords: Self

        /// No suit.
        ///
        /// Not the suit of any card. A position of a spread that has this suit takes the cards that don't have one.
        @Option("None") public static var unsuited: Self

        /// Wands of the tarot, used by homebrew.
        @Option("Wands") public static var wands: Self

        /// Perceptiveness and insight, as a suit of the tarot.
        @Option("Wisdom") public static var wisdom: Self
    }
}

extension Card.Suit: Comparable {
    /// Suits are ordered by name.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
