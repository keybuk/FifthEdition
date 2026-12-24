//
//  Item+WeaponDamage.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Item {
    /// Damage that a weapon does.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct WeaponDamage: Equatable, Hashable, Sendable {
        /// Damage that the weapon does, or `nil` when only ``type`` is given.
        public var roll: Dice?

        /// Type of the damage, or `nil` when it isn't given.
        public var type: Damage?
    }
}
