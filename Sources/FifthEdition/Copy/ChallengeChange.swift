//
//  ChallengeChange.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

/// Change that a copy makes to a creature's challenge.
public enum ChallengeChange: Equatable, Hashable, Sendable {
    /// Multiplies the experience points, rounding down when `roundingDown` is `true` and to the nearest otherwise.
    ///
    /// A creature that states no experience points starts from those of its challenge rating.
    case multiplyExperiencePoints(by: Double, roundingDown: Bool = false)
}
