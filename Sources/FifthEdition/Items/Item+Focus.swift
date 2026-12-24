//
//  Item+Focus.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension Item {
    /// Characters that can cast their spells through an item.
    enum Focus: Equatable, Hashable, Sendable {
        /// Anyone who can cast spells.
        case any

        /// Members of the classes with these names.
        case classes(Set<String>)
    }
}
