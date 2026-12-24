//
//  CharacterOption+OptionType.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension CharacterOption {
    /// Type of character option.
    enum OptionType: String, CaseIterable, Codable, Sendable {
        /// Secret for a character to keep from the others.
        case characterSecret = "Character Secret"

        /// Gift that comes with a price, given by something sinister.
        case darkGift = "Dark Gift"

        /// Feature that the Dungeon Master may allow.
        case optionalFeature = "Optional Feature"

        /// Path for a character to follow.
        case path = "Path"

        /// Feature that takes the place of the one a character's background gives.
        case replacementFeature = "Replacement Feature: Background"

        /// Gift from a god, or another powerful being.
        case supernaturalGift = "Supernatural Gift"
    }
}

extension CharacterOption.OptionType: Comparable {
    /// Types have no order of their own, so are ordered by name.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
