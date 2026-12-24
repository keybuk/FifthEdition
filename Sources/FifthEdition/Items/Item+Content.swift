//
//  Item+Content.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Item {
    /// Thing that comes with an item, such as the arrows of a bundle.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Content: Equatable, Hashable, Sendable {
        /// What the thing is.
        @Init(label: "_")
        public var kind: Kind

        /// Number of them.
        public var quantity: Int = 1
    }
}

public extension Item.Content {
    /// What a thing that comes with an item is.
    enum Kind: Equatable, Hashable, Sendable {
        /// Another item.
        case item(UID)

        /// Something that has no rules, by its name.
        case special(String)
    }
}
