//
//  Bestiary+UnresolvedCopiesError.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import MemberwiseInit

public extension Bestiary {
    /// Error decoding a bestiary whose creatures copy creatures, or apply templates, that the configuration does not
    /// hold.
    ///
    /// The error lists every missing creature and template at once, so that one more decode with them added resolves
    /// every copy.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct UnresolvedCopiesError: Error, Equatable, Hashable, Sendable {
        /// Metadata of the bestiary, whose dependencies name the bestiaries that hold the missing creatures.
        public var meta: Meta?

        /// Creatures that the bestiary's creatures copy, and that neither it nor the configuration holds.
        public var creatures: Set<UID> = []

        /// Templates that the bestiary's creatures apply, and that the configuration doesn't hold.
        public var templates: Set<UID> = []
    }
}
