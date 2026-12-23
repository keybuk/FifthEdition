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
    /// Identity of the action selected.
    var action: UID?

    /// Identity of the condition selected.
    var condition: UID?

    /// Identity of the creature selected.
    var creature: UID?

    /// Identity of the disease selected.
    var disease: UID?

    /// Kind of content selected, or `nil` when none is.
    var kind: ContentKind? = .creatures

    /// Identity of the language selected.
    var language: UID?

    /// Identity of the rule selected.
    var rule: UID?

    /// Identity of the sense selected.
    var sense: UID?

    /// Identity of the skill selected.
    var skill: UID?

    /// Identity of the spell selected.
    var spell: UID?

    /// Identity of the status selected.
    var status: UID?

    /// Identity of the table selected.
    var table: UID?

    /// Displays content in the list for its kind.
    /// - Parameter content: Content to display.
    func open(_ content: ReferencedContent) {
        switch content {
        case let .action(rules):
            action = rules.uid
            kind = .actions
        case let .condition(rules):
            condition = rules.uid
            kind = .conditions
        case let .creature(creature):
            self.creature = creature.uid
            kind = .creatures
        case let .disease(rules):
            disease = rules.uid
            kind = .diseases
        case let .language(rules):
            language = rules.uid
            kind = .languages
        case let .rule(rule):
            self.rule = rule.uid
            kind = .rules
        case let .sense(rules):
            sense = rules.uid
            kind = .senses
        case let .skill(rules):
            skill = rules.uid
            kind = .skills
        case let .spell(spell):
            self.spell = spell.uid
            kind = .spells
        case let .status(rules):
            status = rules.uid
            kind = .statuses
        case let .table(table):
            self.table = table.uid
            kind = .tables
        }
    }
}
