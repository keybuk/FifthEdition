//
//  BonusChange.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

/// Change that a copy makes to a creature's saving throw or skill bonuses.
///
/// `Key` is ``Ability`` for saving throws and ``Skill`` for skills.
public enum BonusChange<Key: Hashable>: Equatable, Hashable {
    /// Adds an amount to the bonus for a key, or to every bonus the creature has when `key` is `nil`.
    case add(Int, to: Key? = nil)

    /// Gives the creature proficiency or expertise, keeping a bonus it has where that is higher.
    case addProficiency([Key: Proficiency])

    /// Removes every bonus.
    case removeAll
}

extension BonusChange: Sendable where Key: Sendable {}
