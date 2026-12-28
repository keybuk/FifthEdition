//
//  Dice+Operation.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

public extension Dice {
    /// Operation combining two notations.
    ///
    /// Operations are in order of precedence, lowest first, and compare in that order.
    enum Operation: Comparable, Equatable, Hashable, Sendable {
        /// Add the right-hand side to the left.
        case add

        /// Subtract the right-hand side from the left.
        case subtract

        /// Multiply the left-hand side by the right.
        case multiply

        /// Divide the left-hand side by the right.
        case divide

        /// Symbol of the operation in the string representation.
        var symbol: String {
            switch self {
            case .add: "+"
            case .subtract: "-"
            case .multiply: "×"
            case .divide: "/"
            }
        }

        /// Returns the result of the operation on two values.
        /// - Parameters:
        ///   - lhs: Value on the left-hand side of the operation.
        ///   - rhs: Value on the right-hand side of the operation.
        /// - Returns: The result, with division by zero giving zero.
        func callAsFunction(_ lhs: Double, _ rhs: Double) -> Double {
            switch self {
            case .add: lhs + rhs
            case .subtract: lhs - rhs
            case .multiply: lhs * rhs
            case .divide: rhs == 0 ? 0 : lhs / rhs
            }
        }
    }
}

public extension Dice {
    /// Returns the notation with the sign of `operand` reversed.
    ///
    /// Dice with a fixed count, and fixed numbers, are negated in place so that negating `2d6` is `-2d6`;
    /// anything else is subtracted from zero.
    static prefix func - (operand: Self) -> Self {
        switch operand {
        case let .dice(die, .fixed(count), selection): .dice(die, count: .fixed(-count), selection: selection)
        case let .fixed(value): .fixed(-value)
        default: .operation(.subtract, 0, operand)
        }
    }

    /// Returns the notation adding `rhs` to `lhs`.
    static func + (lhs: Self, rhs: Self) -> Self {
        .operation(.add, lhs, rhs)
    }

    /// Returns the notation subtracting `rhs` from `lhs`.
    static func - (lhs: Self, rhs: Self) -> Self {
        .operation(.subtract, lhs, rhs)
    }

    /// Returns the notation multiplying `lhs` by `rhs`.
    static func * (lhs: Self, rhs: Self) -> Self {
        .operation(.multiply, lhs, rhs)
    }

    /// Returns the notation dividing `lhs` by `rhs`.
    static func / (lhs: Self, rhs: Self) -> Self {
        .operation(.divide, lhs, rhs)
    }
}

public extension Dice {
    /// Returns the notation adding one of `rhs` to `lhs`.
    static func + (lhs: Self, rhs: Die) -> Self {
        lhs + .dice(rhs)
    }

    /// Returns the notation adding `rhs` to one of `lhs`.
    static func + (lhs: Die, rhs: Self) -> Self {
        .dice(lhs) + rhs
    }

    /// Returns the notation subtracting one of `rhs` from `lhs`.
    static func - (lhs: Self, rhs: Die) -> Self {
        lhs - .dice(rhs)
    }

    /// Returns the notation subtracting `rhs` from one of `lhs`.
    static func - (lhs: Die, rhs: Self) -> Self {
        .dice(lhs) - rhs
    }

    /// Returns the notation rolling `lhs` of the die `rhs`, so that `2 * .d6` is `2d6`.
    ///
    /// The number of dice is a number or variable, or arithmetic on them. A notation that is rolled is multiplied by
    /// one of the die instead, so that `.dice(.d4) * .d6` is `1d4 × 1d6`.
    static func * (lhs: Self, rhs: Die) -> Self {
        if lhs.rollsDice { lhs * .dice(rhs) } else { .dice(rhs, count: lhs) }
    }

    /// Returns the notation rolling `rhs` of the die `lhs`, so that `.d6 * 2` is `2d6`.
    ///
    /// The number of dice is a number or variable, or arithmetic on them. A notation that is rolled is multiplied by
    /// one of the die instead, so that `.d6 * .dice(.d4)` is `1d6 × 1d4`.
    static func * (lhs: Die, rhs: Self) -> Self {
        if rhs.rollsDice { .dice(lhs) * rhs } else { .dice(lhs, count: rhs) }
    }

    /// Returns the notation dividing `lhs` by one of `rhs`.
    static func / (lhs: Self, rhs: Die) -> Self {
        lhs / .dice(rhs)
    }

    /// Returns the notation dividing one of `lhs` by `rhs`.
    static func / (lhs: Die, rhs: Self) -> Self {
        .dice(lhs) / rhs
    }
}

extension Dice {
    /// How tightly a notation binds when it is one side of an operation, lowest first.
    enum Precedence: Comparable {
        /// An addition or subtraction.
        case additive

        /// A multiplication or division.
        case multiplicative

        /// Anything that is not an operation, such as dice or a fixed number.
        case primary
    }
}

extension Dice {
    /// How tightly the notation binds when it is one side of an operation.
    ///
    /// The left-hand side of an operation needs parentheses when its precedence is lower than that of the
    /// operation, and the right-hand side when its precedence is lower or the same.
    var precedence: Precedence {
        switch self {
        case .operation(.add, _, _), .operation(.subtract, _, _): .additive
        case .operation(.multiply, _, _), .operation(.divide, _, _): .multiplicative
        default: .primary
        }
    }
}
