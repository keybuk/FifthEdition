//
//  Die+Operation.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

public extension Die {
    /// Returns the notation adding one of `rhs` to one of `lhs`.
    static func + (lhs: Self, rhs: Self) -> Dice {
        .dice(lhs) + .dice(rhs)
    }

    /// Returns the notation subtracting one of `rhs` from one of `lhs`.
    static func - (lhs: Self, rhs: Self) -> Dice {
        .dice(lhs) - .dice(rhs)
    }

    /// Returns the notation rolling `lhs` for the number of the die `rhs`, so that `.d6 * .d4` is `(1d6)d4`.
    ///
    /// Use `.dice(.d6) * .d4` to multiply the two, which is `1d6 × 1d4`.
    static func * (lhs: Self, rhs: Self) -> Dice {
        .dice(rhs, count: .dice(lhs))
    }

    /// Returns the notation dividing one of `lhs` by one of `rhs`.
    static func / (lhs: Self, rhs: Self) -> Dice {
        .dice(lhs) / .dice(rhs)
    }
}
