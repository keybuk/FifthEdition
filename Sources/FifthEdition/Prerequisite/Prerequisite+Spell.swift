//
//  Prerequisite+Spell.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension Prerequisite {
    /// Spell that must be known.
    enum Spell: Equatable, Hashable, Sendable {
        /// Knows a cantrip.
        case cantrip(UID)

        /// Knows a spell, or has a warlock feature that curses.
        case curse(UID)

        /// Knows a spell that matches a filter, which `text` describes, with `summary` as shorter text for lists.
        case matching(filter: String, text: String, summary: String? = nil)

        /// Knows a spell.
        case spell(UID)
    }
}
