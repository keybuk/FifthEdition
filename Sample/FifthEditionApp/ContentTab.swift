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

    /// Conditions.
    case conditions

    /// Creatures.
    case creatures

    /// Diseases.
    case diseases

    /// Languages.
    case languages

    /// Rules.
    case rules

    /// Senses.
    case senses

    /// Skills.
    case skills

    /// Spells.
    case spells

    /// Statuses.
    case statuses

    /// Tables.
    case tables
}
