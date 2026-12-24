//
//  StartingEquipment+Equipment.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension StartingEquipment {
    /// Piece of equipment, or several of the same.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Equipment: Equatable, Hashable, Sendable {
        /// What the equipment is.
        @Init(label: "_")
        public var kind: Kind

        /// Name to use in place of that of the item.
        public var displayName: String?

        /// Number of them.
        public var quantity: Int = 1

        /// Value in copper pieces of the coins it contains.
        public var containedValue: Int?

        /// What it is worth in copper pieces, when that isn't the usual price of the item.
        public var worth: Int?
    }
}

public extension StartingEquipment.Equipment {
    /// What a piece of equipment is.
    enum Kind: Equatable, Hashable, Sendable {
        /// Any item of one of a set of types, for the player to choose.
        case anyOf(Set<EquipmentType>)

        /// Coins with a total value in copper pieces.
        case coins(Int)

        /// Published item.
        case item(UID)

        /// Something that isn't published as an item, by name.
        case special(String)
    }
}
