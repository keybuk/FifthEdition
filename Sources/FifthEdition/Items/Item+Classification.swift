//
//  Item+Classification.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Item {
    /// What kind of thing an item is.
    ///
    /// The books print this in italics under the name of the item, such as "Weapon (Longsword)".
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Classification: Equatable, Hashable, Sendable {
        /// Type of the item, or `nil` when ``kinds`` says what it is.
        public var type: Sourced<ItemType>?

        /// Second type of an item that is two things at once, such as a rod that is also a weapon.
        public var alternativeType: Sourced<ItemType>?

        /// Category of the weapon, or `nil` when the item isn't one.
        public var weaponCategory: WeaponCategory?

        /// Kinds of thing that the item is.
        public var kinds: Set<Kind> = []

        /// Age of technology that the item belongs to, or `nil` for the usual one.
        public var age: Age?

        /// Ways that the poison gets to its victim.
        public var poisonTypes: Set<PoisonType> = []

        /// Mundane item that the magic item is, such as a longsword.
        public var baseItem: UID?
    }
}
