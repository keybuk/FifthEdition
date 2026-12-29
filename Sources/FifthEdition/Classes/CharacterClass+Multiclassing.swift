//
//  CharacterClass+Multiclassing.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import MemberwiseInit

public extension CharacterClass {
    /// Rules for a character that gains a class in addition to their first.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Multiclassing: Equatable, Hashable, Sendable {
        /// Requirements that the character must meet, or `nil` for the usual ones: a score of 13 in the primary ability
        /// of the class.
        public var requirements: Requirements?

        /// Proficiencies that the character gains with the class, in place of those that a new character has.
        public var proficienciesGained: StartingProficiencies?

        /// Anything else that the character needs to know.
        public var entries: [Entry] = []
    }
}
