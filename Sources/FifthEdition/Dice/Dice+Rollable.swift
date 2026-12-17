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
    /// The averages of the terms that roll dice are added before rounding towards zero, and the terms
    /// that roll no dice are then added, so that `2d6 + 1d8 + 3` is 14. Within a term the exact averages are used, so
    /// that `1d6 × 10` is 35, and `2d20kh1` is 13. A count of dice that is not a whole number is rounded towards
    /// zero, as it is when rolled, so that `2.5d6` is 7.
    public var average: Int {
        let (dice, modifiers) = terms.reduce((0.0, 0.0)) { partialResult, term in
            let mean = term.isSubtracted ? -term.notation.mean : term.notation.mean
            return if term.notation.rollsDice {
                (partialResult.0 + mean, partialResult.1)
            } else {
                (partialResult.0, partialResult.1 + mean)
            }
        }
        return Int(roundingTowardZero: dice) + Int(roundingTowardZero: modifiers)
    }

    /// The average roll, before rounding.
    private var mean: Double {
        switch self {
        case let .dice(die, count, nil):
            // A count that is not itself rolled is rounded towards zero, as it is when the dice are rolled.
            return (count.rollsDice ? count.mean : count.mean.rounded(.towardZero)) * Double(die.sides + 1) / 2
        case let .dice(die, count, selection?):
            // Only whole dice are rolled, so the average count is rounded towards zero.
            let rolledCount = Int(roundingTowardZero: count.mean)
            let mean = selection.mean(of: abs(rolledCount), die)
            return rolledCount < 0 ? -mean : mean
        case let .function(function, value): return function(value.mean)
        case let .fixed(value): return value
        case let .operation(operation, lhs, rhs): return operation(lhs.mean, rhs.mean)
        case let .variable(variable): return variable.defaultValue
        }
    }

    /// The range of possible rolls, rounded towards zero.
    public var range: ClosedRange<Int> {
        Int(roundingTowardZero: bounds.lowerBound)...Int(roundingTowardZero: bounds.upperBound)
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
            // instead, and those are taken to be -1 and 1.
            let (lhsBounds, rhsBounds) = (lhs.bounds, rhs.bounds)
            let divisors: [Double] = [rhsBounds.lowerBound, rhsBounds.upperBound]
                + [-1, 1].filter { operation == .divide && rhsBounds.contains(0) && rhsBounds.contains($0) }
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
        Int(roundingTowardZero: value(using: &generator))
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

private extension Int {
    /// Creates an integer from a value rounded towards zero, or the nearest representable integer.
    ///
    /// A value that differs from a whole number only by the error of floating-point arithmetic is that number.
    init(roundingTowardZero value: Double) {
        let nearest = value.rounded()
        let whole = abs(value - nearest) < 1e-9 ? nearest : value.rounded(.towardZero)
        self = Int(exactly: whole) ?? (value < 0 ? .min : .max)
    }
}
