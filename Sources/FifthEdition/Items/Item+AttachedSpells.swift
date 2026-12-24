//
//  Item+AttachedSpells.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Item {
    /// Spells that an item casts, for finding the items that cast a spell.
    ///
    /// The text of the item says the same, in more detail.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct AttachedSpells: Equatable, Hashable, Sendable {
        /// Ability that the spells are cast with, or `nil` for the character's usual one.
        public var ability: Ability?

        /// Name of the resource that is spent to cast spells whose usage is ``Usage/resource(_:)``.
        public var resourceName: String?

        /// Spells that the item casts, by how each is used.
        public var spells: [Usage: Set<UID>] = [:]
    }
}

public extension Item.AttachedSpells {
    /// How a character uses an item to cast a spell.
    ///
    /// Where `isEach` is `true` the number of times applies to each spell, rather than being shared between them.
    enum Usage: Equatable, Hashable, Sendable {
        /// Can be cast at will.
        case atWill

        /// Can be cast by spending a number of the charges of the item.
        case charges(Int)

        /// Can be cast a number of times per day.
        case daily(Int, isEach: Bool = false)

        /// Can be cast a number of times, and never again.
        case limited(Int, isEach: Bool = false)

        /// Can be cast in some other way.
        case other

        /// Can be cast by spending an amount of the resource that ``Item/AttachedSpells/resourceName`` names.
        case resource(Int)

        /// Can be cast a number of times per short or long rest.
        case rest(Int, isEach: Bool = false)

        /// Can be cast only as rituals.
        case ritual
    }
}
