//
//  Item+Dimensions.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Item {
    /// Size of an item, such as a bar of metal.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Dimensions: Equatable, Hashable, Sendable {
        /// Length in inches.
        public var length: Double?

        /// Width in inches.
        public var width: Double?

        /// Thickness in inches.
        public var thickness: Double?
    }
}
