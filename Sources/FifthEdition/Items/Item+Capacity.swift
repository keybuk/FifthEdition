//
//  Item+Capacity.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Item {
    /// What a container can hold.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Capacity: Equatable, Hashable, Sendable {
        /// Numbers of items that the container can hold, where each element is an amount that it can hold as well
        /// as the others, of any one of the items in it.
        public var items: [[UID: Int]] = []

        /// Whether the things in the container weigh nothing.
        public var isWeightless: Bool = false

        /// Cubic feet that each compartment of the container can hold.
        public var volumes: [Double] = []

        /// Pounds that each compartment of the container can hold.
        public var weights: [Double] = []
    }
}
