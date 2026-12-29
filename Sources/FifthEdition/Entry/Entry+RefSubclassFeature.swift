//
//  Entry+RefSubclassFeature.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

public extension Entry {
    /// Reference to a subclass feature.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct RefSubclassFeature: Codable, Equatable, Hashable, Sendable {
        /// Identifier of the subclass feature.
        @Init(label: "_")
        public var subclassFeature: SubclassFeature.Identifier
    }
}
