//
//  Creature+Variant+Version.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import MemberwiseInit

public extension Creature.Variant {
    /// How a variant makes a second stat block from the creature it belongs to.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Version: Equatable, Hashable, Sendable {
        /// Name of the stat block, when it isn't the name of the variant.
        public var name: String?

        /// Source of the stat block, when it isn't the source of the variant.
        public var source: String?

        /// What the stat block adds to the creature.
        public var adds: Addition
    }
}

public extension Creature.Variant.Version {
    /// What a variant's stat block adds to the creature.
    enum Addition: Equatable, Hashable, Sendable {
        /// Each named entry of the variant, as an item of a property.
        case namedEntries(to: Property)

        /// The whole variant, as an item of a property named after it.
        case variant(to: Property)
    }
}

public extension Creature.Variant.Version {
    /// Property of a creature that a variant's stat block adds to.
    enum Property: String, Codable, Equatable, Hashable, Sendable {
        /// ``Creature/action``.
        case action

        /// ``Creature/bonus``.
        case bonus

        /// ``Creature/trait``.
        case trait
    }
}
