//
//  HitPointsChange.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

/// Change that a copy makes to a creature's hit points.
public enum HitPointsChange: Equatable, Hashable, Sendable {
    /// Multiplies the average hit points, rounding down when `roundingDown` is `true` and to the nearest otherwise.
    case multiplyAverage(by: Double, roundingDown: Bool = false)

    /// Removes the hit points.
    case removeAll

    /// Puts text before and after the formula, which then no longer reads as dice.
    case wrapFormula(prefix: String, suffix: String)
}
