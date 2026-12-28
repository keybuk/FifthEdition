//
//  Recipe+Servings.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

public extension Recipe {
    /// How many people a recipe serves.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Servings: Equatable, Hashable, Sendable {
        /// Number of people, which is a range when it depends on how hungry they are.
        @Init(label: "_")
        public var count: ClosedRange<Double>

        /// What follows the number, such as "as a snack".
        public var note: Entry?
    }
}
