//
//  Item+AbilityScores.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Item {
    /// Ability scores that an item changes.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct AbilityScores: Equatable, Hashable, Sendable {
        /// Scores that the item sets, for a character whose own is lower.
        public var scores: [Ability: Int] = [:]

        /// Amounts that the item adds to scores.
        public var increases: [Ability: Int] = [:]

        /// Increase that the player chooses where to put, or `nil` when there is none.
        public var choice: Choice?
    }
}

public extension Item.AbilityScores {
    /// Increase that the player chooses where to put.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Choice: Equatable, Hashable, Sendable {
        /// Abilities to choose from.
        public var from: Set<Ability>

        /// Number of abilities to choose.
        public var count: Int = 1

        /// Amount to increase each by.
        public var amount: Int = 1
    }
}
