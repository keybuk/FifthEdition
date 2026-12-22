//
//  SenseChange.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

/// Change that a copy makes to a creature's senses.
public enum SenseChange: Equatable, Hashable, Sendable {
    /// Adds senses, or lengthens the range of a sense the creature has; a range is never shortened.
    case append(_ senses: Set<Creature.Sense>)
}
