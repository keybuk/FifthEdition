//
//  Item+WeaponRange.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Item {
    /// Range that a weapon can be shot or thrown.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct WeaponRange: Equatable, Hashable, Sendable {
        /// Range in feet at which the weapon is as accurate as ever.
        @Init(label: "_")
        public var normal: Int

        /// Range in feet that attacks with disadvantage can reach, or `nil` when there is only one range.
        public var long: Int?
    }
}
