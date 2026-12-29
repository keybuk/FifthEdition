//
//  Entry+RefClassFeature.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

public extension Entry {
    /// Reference to a class feature.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct RefClassFeature: Codable, Equatable, Hashable, Sendable {
        /// Identifier of the class feature.
        @Init(label: "_")
        public var classFeature: ClassFeature.Identifier
    }
}
