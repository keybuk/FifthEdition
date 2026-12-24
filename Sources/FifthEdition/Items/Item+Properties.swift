//
//  Item+Properties.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Item {
    /// Properties of an item, with the amounts that they need.
    ///
    /// The books print each amount after the property that needs it, such as "Thrown (Range 20/60)".
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Properties: Equatable, Hashable, Sendable {
        /// Ammunition that the item shoots, or `nil` when it shoots none.
        public var ammunition: UID?

        /// Range of the item, or `nil` when it has none.
        public var range: WeaponRange?

        /// Number of shots before the item needs reloading, or `nil` when it doesn't need it.
        public var reload: Int?

        /// Properties of the item.
        public var values: Set<Sourced<ItemProperty>> = []

        /// Damage that a versatile weapon does when used with two hands.
        public var versatileDamage: Dice?
    }
}
