//
//  ReferencedContent.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition

/// Content that a reference in markup refers to.
enum ReferencedContent: Equatable, Hashable, Sendable {
    /// Rules for a condition.
    case condition(Condition.Rules)

    /// Creature.
    case creature(Creature)

    /// Rules for a disease.
    case disease(Disease.Rules)

    /// Rules for a sense.
    case sense(Sense.Rules)

    /// Rules for a skill.
    case skill(Skill.Rules)

    /// Spell.
    case spell(Spell)

    /// Rules for a status.
    case status(Status.Rules)
}

extension ReferencedContent: Identifiable {
    var id: Self {
        self
    }
}
