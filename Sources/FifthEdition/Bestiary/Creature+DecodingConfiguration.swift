//
//  Creature+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import MemberwiseInit

public extension Creature {
    /// Configuration for decoding a creature that may be a copy of another.
    ///
    /// The caller finds the parent and templates that a ``Copy`` names, and supplies them:
    ///
    /// ```swift
    /// let goblin = try JSONDecoder().decode(Creature.self, from: goblinData)
    /// let archer = try JSONDecoder().decode(Creature.self,
    ///                                       from: archerData,
    ///                                       configuration: Creature.DecodingConfiguration(parent: goblin))
    /// ```
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Creature that a copy starts from, or `nil` when the creature is not a copy.
        public var parent: Creature?

        /// Templates that a copy may apply, by identity.
        public var templates: [UID: CreatureTemplate] = [:]
    }
}
