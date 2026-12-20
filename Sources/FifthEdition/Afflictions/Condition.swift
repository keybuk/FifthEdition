//
//  Condition.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/30/26.
//

import RawRepresentableOptions

/// Condition affecting a creature.
///
/// A condition is a temporary game state. The definition of a condition says how it affects its recipient.
@RawRepresentableOptions
public struct Condition: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Unable to see.
    public static var blinded: Self

    /// Under the sway of another creature.
    public static var charmed: Self

    /// Unable to hear.
    public static var deafened: Self

    /// Worn down, in cumulative levels.
    public static var exhaustion: Self

    /// Afraid of the source of its fear.
    public static var frightened: Self

    /// Held in place by another creature.
    public static var grappled: Self

    /// Unable to take actions or reactions.
    public static var incapacitated: Self

    /// Unable to be seen without magic or a special sense.
    public static var invisible: Self

    /// Unable to move or act.
    public static var paralyzed: Self

    /// Transformed into a solid, inanimate substance.
    public static var petrified: Self

    /// Weakened by poison.
    public static var poisoned: Self

    /// Lying on the ground.
    public static var prone: Self

    /// Bound and unable to move.
    public static var restrained: Self

    /// Dazed and unable to act.
    public static var stunned: Self

    /// Unaware of its surroundings and unable to act.
    public static var unconscious: Self

    /// Afflicted by a disease.
    public static var disease: Self
}
