//
//  Entry+RefOptionalFeature.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

public extension Entry {
    /// Reference to an optional feature.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct RefOptionalFeature: Codable, Equatable, Hashable, Sendable {
        /// Parts of the optional feature to preserve when rendering.
        @MemberwiseInit(.public, optionalsDefaultNil: true)
        public struct Preserve: Codable, Equatable, Hashable, Sendable {
            /// Whether to preserve the prerequisite.
            public var prerequisite: Bool?

            /// Whether to preserve the resource consumption.
            public var consumes: Bool?
        }

        /// UID of the optional feature.
        @Init(label: "_")
        public var optionalFeature: String

        /// Name to display in place of the feature's name.
        public var name: String?

        /// Parts of the optional feature to preserve when rendering.
        public var preserve: Preserve?

        enum CodingKeys: String, CodingKey {
            case optionalFeature = "optionalfeature"
            case name
            case preserve
        }
    }
}
