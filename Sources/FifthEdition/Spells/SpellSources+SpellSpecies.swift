//
//  SpellSources+SpellSpecies.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import MemberwiseInit

public extension SpellSources {
    /// Species that has a spell.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct SpellSpecies: Equatable, Hashable, Sendable {
        /// Name of the species, which for a subspecies includes that of its species, such as "Elf (High)".
        public var name: String

        /// Source identifier of the species.
        public var source: String

        /// Species that it is a subspecies of.
        public var base: UID?
    }
}

public extension SpellSources.SpellSpecies {
    /// Returns the identifier of the species.
    var uid: UID {
        UID(name, source: source)
    }
}
