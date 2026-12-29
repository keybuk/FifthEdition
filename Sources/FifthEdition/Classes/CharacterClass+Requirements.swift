//
//  CharacterClass+Requirements.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import MemberwiseInit

public extension CharacterClass {
    /// Requirements that a character must meet to take a class.
    ///
    /// A character needs every score in ``abilities``, and any one of those in each of the ``alternatives``.
    @MemberwiseInit(.public)
    struct Requirements: Equatable, Hashable, Sendable {
        /// Lowest ability scores that the character must have.
        public var abilities: [Ability: Int] = [:]

        /// Lowest ability scores, any one of which is enough from each element.
        public var alternatives: [[Ability: Int]] = []

        /// Anything else that the character must do or have.
        public var entries: [Entry] = []
    }
}
