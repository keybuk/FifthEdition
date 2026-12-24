//
//  Item+SpeedChanges.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Item {
    /// Speeds that an item changes.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct SpeedChanges: Equatable, Hashable, Sendable {
        /// Feet to add to each speed.
        public var bonuses: [Movement: Int] = [:]

        /// Feet to add to every speed that the character has.
        public var bonusToAll: Int?

        /// Speeds that are the same as another of the character's.
        public var equalities: [Movement: Movement] = [:]

        /// Numbers to multiply each speed by, once it has been set.
        public var multipliers: [Movement: Double] = [:]

        /// Speeds in feet that the character has, if their own is lower.
        public var speeds: [Movement: Int] = [:]
    }
}
