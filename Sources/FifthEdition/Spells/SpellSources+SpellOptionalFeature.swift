//
//  SpellSources+SpellOptionalFeature.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import MemberwiseInit

public extension SpellSources {
    /// Optional feature that has a spell.
    @MemberwiseInit(.public)
    struct SpellOptionalFeature: Equatable, Hashable, Sendable {
        /// Name of the feature.
        public var name: String

        /// Source identifier of the feature.
        public var source: String

        /// Types of the feature, such as an Eldritch Invocation.
        public var types: Set<OptionalFeatureType> = []
    }
}

public extension SpellSources.SpellOptionalFeature {
    /// Returns the identifier of the feature.
    var uid: UID {
        UID(name, source: source)
    }
}
