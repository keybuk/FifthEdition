//
//  Creature+Sidekick.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

import MemberwiseInit

public extension Creature {
    /// Creature's sidekick role.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Sidekick: Equatable, Hashable, Sendable {
        /// Equivalent character's level.
        public var level: Int?

        /// Type of sidekick.
        public var type: SidekickType?

        /// Tags.
        public var tags: Set<Tag> = []

        /// Whether the sidekick details should be hidden.
        public var isHidden: Bool = false
    }
}
