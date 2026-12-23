//
//  Navigation.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import Observation

/// What a window is displaying.
@MainActor
@Observable
final class Navigation {
    /// Identity of the creature selected.
    var creature: UID?

    /// Identity of the spell selected.
    var spell: UID?

    /// Tab selected.
    var tab: ContentTab = .creatures

    /// Displays content in the tab for its kind, if there is one.
    /// - Parameter content: Content to display.
    func open(_ content: ReferencedContent) {
        switch content {
        case let .creature(creature):
            self.creature = creature.uid
            tab = .creatures
        case let .spell(spell):
            self.spell = spell.uid
            tab = .spells
        case .condition, .disease, .sense, .skill, .status:
            break
        }
    }
}
