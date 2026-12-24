//
//  Item+Charges.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Item {
    /// Charges that an item spends to use its magic.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Charges: Equatable, Hashable, Sendable {
        /// Number of charges that the item holds, or `nil` when it isn't given.
        public var maximum: Dice?

        /// When the item regains charges, or `nil` when it doesn't.
        public var recharge: Recharge?

        /// Number of charges that the item regains, or `nil` when it regains them all.
        public var rechargeAmount: Dice?
    }
}
