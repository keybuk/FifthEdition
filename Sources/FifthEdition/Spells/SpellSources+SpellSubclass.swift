//
//  SpellSources+SpellSubclass.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import MemberwiseInit

public extension SpellSources {
    /// Subclass that has a spell.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct SpellSubclass: Equatable, Hashable, Sendable {
        /// Name of the subclass.
        public var name: String

        /// Short name of the subclass.
        public var shortName: String

        /// Class that the subclass belongs to.
        public var characterClass: SpellClass

        /// Source identifier of the subclass.
        public var source: String

        /// Choice within the subclass that has the spell, such as the land that a Circle of the Land druid is from.
        public var choice: String?
    }
}

public extension SpellSources.SpellSubclass {
    /// Returns the identifier of the subclass.
    var identifier: Subclass.Identifier {
        Subclass.Identifier(shortName, characterClass: characterClass.uid, source: source)
    }
}
