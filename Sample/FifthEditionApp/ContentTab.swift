//
//  ContentTab.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

/// Tab of a window, one for each kind of content.
enum ContentTab: Equatable, Hashable, Sendable {
    /// Actions.
    case actions

    /// Creatures.
    case creatures

    /// Languages.
    case languages

    /// Rules.
    case rules

    /// Spells.
    case spells
}
