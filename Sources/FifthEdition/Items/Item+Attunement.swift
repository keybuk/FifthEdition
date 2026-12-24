//
//  Item+Attunement.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Item {
    /// What a character needs in order to attune to an item.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Attunement: Equatable, Hashable, Sendable {
        /// What the item needs.
        public var requirement: Requirement

        /// Characters who can attune to the item, of whom any will do, or an empty set when anyone can.
        ///
        /// ``requirement`` says the same in words.
        public var attuners: Set<Attuner> = []

        /// What a second form of the item needs, or `nil` when it has none.
        public var alternative: Requirement?

        /// Characters who can attune to a second form of the item.
        public var alternativeAttuners: Set<Attuner> = []
    }
}

public extension Item.Attunement {
    /// Whether an item needs attunement, and by whom.
    enum Requirement: Equatable, Hashable, Sendable {
        /// Anyone can attune to the item, and must to use its magic.
        case anyone

        /// Anyone can attune to the item, and gains more by it.
        case optional

        /// Only some can attune to the item, which the text describes in words that follow "requires attunement", such
        /// as `by a wizard`.
        ///
        /// May contain inline markup, see <doc:Markup>.
        case restricted(String)
    }
}
