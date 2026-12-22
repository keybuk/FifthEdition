//
//  Bestiary+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import MemberwiseInit

public extension Bestiary {
    /// Configuration for decoding a bestiary whose creatures copy creatures in other bestiaries, or apply templates.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Creatures from other bestiaries that the bestiary's creatures may copy, by identity.
        public var creatures: [UID: Creature] = [:]

        /// Templates that the bestiary's creatures may apply, by identity.
        public var templates: [UID: CreatureTemplate] = [:]
    }
}
