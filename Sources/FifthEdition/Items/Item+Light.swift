//
//  Item+Light.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Item {
    /// Light that an item sheds.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Light: Equatable, Hashable, Sendable {
        /// Feet to which the light is bright, or `nil` when it is only dim.
        public var bright: Double?

        /// Feet to which the light is dim, including those where it is bright, or `nil` when it is only bright.
        public var dim: Double?

        /// Shape of the light.
        public var shape: Shape = .radius
    }
}

public extension Item.Light {
    /// Shape of a light.
    enum Shape: String, CaseIterable, Codable, Sendable {
        /// Shines in one direction.
        case cone

        /// Shines all around.
        case radius
    }
}
