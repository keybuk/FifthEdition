//
//  Dice+Rollable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

extension Dice: Rollable {
    /// The average roll.
    ///
    /// A variable counts as the default value of a ``Variable/prompt(_:)``, or zero, here and in ``range`` and
    /// ``roll(using:)``. Use ``resolving(_:)`` to give variables their values first.
    ///
    /// The exact average of the whole notation is rounded down, so that `1d8 + 1d6` is 8, `1d4 - 3` is -1, `1d6 × 10`
    /// is 35, `2d20kh1` is 13, and `10 / 1d4` is 5. A count of dice that is not a whole number is rounded towards zero,
    /// as it is when rolled, so that `2.5d6` is 7.
    ///
    /// Dividing by dice, applying a function to them, or rolling the number of dice, needs the chance of each value.
    /// With more dice than those can be worked out for, such as in `10 / 100d100`, the average is an estimate from the
    /// average of each part.
    public var average: Int {
        Int(mean, rounding: .down)
    }

    /// The average roll, before rounding.
    private var mean: Double {
        switch self {
        case let .dice(die, count, selection):
            return count.mean { value in
                // Only whole dice are rolled, so the count is rounded towards zero.
                let rolledCount = Int(value, rounding: .towardZero)
                let mean = selection?.mean(of: abs(rolledCount), die)
                    ?? Double(abs(rolledCount)) * Double(die.sides + 1) / 2
                return rolledCount < 0 ? -mean : mean
            }
        case let .function(function, value): return value.mean { function($0) }
        case let .fixed(value): return value
        case let .operation(operation, lhs, rhs):
            // Each side is rolled separately, so the average of the result is that of the averages, except that a
            // divisor needs the chance of each of its values.
            let lhsMean = lhs.mean
            return if operation == .divide {
                rhs.mean { operation(lhsMean, $0) }
            } else {
                operation(lhsMean, rhs.mean)
            }
        case let .variable(variable): return variable.defaultValue
        }
    }

    /// Returns the average result of changing the value rolled, before rounding.
    /// - Parameter transform: Returns the result for a value.
    /// - Returns: The average, which is estimated from the average roll when there are too many values.
    private func mean(of transform: (Double) -> Double) -> Double {
        // Without dice there is only one value, and nothing to average.
        if rollsDice, let distribution { distribution.mean(of: transform) } else { transform(mean) }
    }

    /// The range of possible rolls, rounded towards zero.
    ///
    /// Dividing by dice uses each value they can have, so that `10 / (1d4 / 2 - 1)` is -20 to 20. With more dice than
    /// can be counted that way, the range can be too narrow when the divisor can be a fraction between -1 and 1.
    public var range: ClosedRange<Int> {
        Int(bounds.lowerBound, rounding: .towardZero)...Int(bounds.upperBound, rounding: .towardZero)
    }

    /// The range of possible rolls, before rounding.
    var bounds: ClosedRange<Double> {
        switch self {
        case let .dice(die, count, selection):
            // Only whole dice are rolled, so the count is taken from its rounded `range` and not its `bounds`, and
            // only those added to the total are counted.
            let counts = [count.range.lowerBound, count.range.upperBound].map { rolled in
                let kept = selection?.keptCount(of: abs(rolled)) ?? abs(rolled)
                return rolled < 0 ? -kept : kept
            }
            let lowerBound = min(counts[0], counts[0] * die.sides)
            let upperBound = max(counts[1], counts[1] * die.sides)
            return Double(lowerBound)...Double(upperBound)
        case let .function(function, value):
            return function(value.bounds.lowerBound)...function(value.bounds.upperBound)
        case let .fixed(value):
            return value...value
        case let .operation(operation, lhs, rhs):
            // The extremes of an operation come from the extremes of each side, except when dividing by a range
            // that includes zero. Division by zero gives zero, so the divisors nearest zero give the extremes
            // instead, and those are found by trying every divisor.
            let (lhsBounds, rhsBounds) = (lhs.bounds, rhs.bounds)
            let divisors: [Double] = if operation == .divide, rhsBounds.contains(0) {
                if let distribution = rhs.distribution {
                    Array(distribution.chances.keys)
                } else {
                    // With too many to try, those nearest zero are taken to be -1 and 1.
                    [rhsBounds.lowerBound, rhsBounds.upperBound] + [-1, 1].filter { rhsBounds.contains($0) }
                }
            } else {
                [rhsBounds.lowerBound, rhsBounds.upperBound]
            }
            let results = [lhsBounds.lowerBound, lhsBounds.upperBound].flatMap { lhsBound in
                divisors.map { operation(lhsBound, $0) }
            }
            return (results.min() ?? 0)...(results.max() ?? 0)
        case let .variable(variable):
            return variable.defaultValue...variable.defaultValue
        }
    }

    /// Returns a random roll using the given generator as a source for randomness.
    /// - Parameter generator: The random number generator to use when creating the roll.
    /// - Returns: A random value within ``range``.
    public func roll(using generator: inout some RandomNumberGenerator) -> Int {
        Int(value(using: &generator), rounding: .towardZero)
    }

    /// Returns a random roll, before rounding.
    private func value(using generator: inout some RandomNumberGenerator) -> Double {
        switch self {
        case let .dice(die, count, selection):
            let rolledCount = count.roll(using: &generator)
            let rolls = (0..<abs(rolledCount)).map { _ in die.roll(using: &generator) }
            let total = (selection?.selecting(from: rolls) ?? rolls[...]).reduce(0, +)
            return Double(rolledCount < 0 ? -total : total)
        case let .function(function, value):
            return function(value.value(using: &generator))
        case let .fixed(value):
            return value
        case let .operation(operation, lhs, rhs):
            let lhsValue = lhs.value(using: &generator)
            return operation(lhsValue, rhs.value(using: &generator))
        case let .variable(variable):
            return variable.defaultValue
        }
    }
}

private extension Dice {
    /// Whether any dice are rolled.
    var rollsDice: Bool {
        switch self {
        case .dice: true
        case let .function(_, value): value.rollsDice
        case .fixed: false
        case let .operation(_, lhs, rhs): lhs.rollsDice || rhs.rollsDice
        case .variable: false
        }
    }
}

extension Int {
    /// Creates an integer from a value after rounding it, or the nearest representable integer.
    ///
    /// A value that differs from a whole number only by the error of floating-point arithmetic is that number.
    ///
    /// - Parameters:
    ///   - value: Value to round.
    ///   - rule: How to round a value that is not a whole number.
    init(_ value: Double, rounding rule: FloatingPointRoundingRule) {
        let nearest = value.rounded()
        let whole = abs(value - nearest) < 1e-9 ? nearest : value.rounded(rule)
        self = Int(exactly: whole) ?? (value < 0 ? .min : .max)
    }
}
