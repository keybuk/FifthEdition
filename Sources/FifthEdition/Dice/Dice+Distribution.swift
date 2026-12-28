//
//  Dice+Distribution.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation

extension Dice {
    /// Values that a notation can have, before rounding, and the chance of each.
    ///
    /// The average of a division or function can't be worked out from the average of its parts. For example
    /// `10 / 1d4` averages a little more than 5, while ten divided by the average of `1d4` is only 4. The chance of
    /// each value gives the exact answer.
    struct Distribution {
        /// Chance of each value the notation can have, which add up to one.
        var chances: [Double: Double]
    }
}

extension Dice.Distribution {
    /// Number of steps beyond which a distribution takes too long to work out.
    ///
    /// Far more than any dice in the books need, and enough for `100d6`.
    private static let maximumSteps = 250_000.0

    /// Initialize the distribution of a notation that always has the same value.
    /// - Parameter value: Value of the notation.
    init(certain value: Double) {
        chances = [value: 1]
    }

    /// Initialize the distribution of the total of dice, whose number may itself be rolled.
    /// - Parameters:
    ///   - die: Die rolled.
    ///   - count: Distribution of the number of dice rolled.
    ///   - selection: Dice rolled that are added to the total, or `nil` for all of them.
    /// - Returns: `nil` if there are too many dice.
    init?(_ die: Die, count: Self, selection: Dice.Selection?) {
        // Only whole dice are rolled, so different values can roll the same number of dice.
        let counts = count.map { Double(Int($0, rounding: .towardZero)) }

        // Each die after the first is added to every total of those before it, and a selection also has to go through
        // the number of dice found for each value.
        let sides = Double(die.sides)
        let steps = counts.chances.keys.map(abs).reduce(0.0) { steps, count in
            steps + sides + count * max(count - 1, 0) * sides * sides / 2 * (selection == nil ? 1 : count)
        }
        guard steps <= Self.maximumSteps else { return nil }

        chances = counts.chances.reduce(into: [:]) { chances, element in
            let rolled = Int(abs(element.key))
            let totals = if let selection, selection.keptCount(of: rolled) < rolled {
                Self(rolling: rolled, die, keeping: selection)
            } else {
                Self(rolling: rolled, die)
            }
            for (total, chance) in totals.chances {
                chances[element.key < 0 ? -total : total, default: 0] += chance * element.value
            }
        }
    }

    /// Initialize the distribution of the total of a number of dice.
    /// - Parameters:
    ///   - count: Number of dice rolled.
    ///   - die: Die rolled.
    private init(rolling count: Int, _ die: Die) {
        let roll = Self(chances: Dictionary(uniqueKeysWithValues: die.range.map { value in
            (Double(value), 1 / Double(die.sides))
        }))
        self = (0..<count).reduce(Self(certain: 0)) { total, _ in total.combined(with: roll, by: +) }
    }

    /// Initialize the distribution of the total of the dice kept by a selection.
    /// - Parameters:
    ///   - count: Number of dice rolled.
    ///   - die: Die rolled.
    ///   - selection: Dice rolled that are added to the total.
    private init(rolling count: Int, _ die: Die, keeping selection: Dice.Selection) {
        let kept = selection.keptCount(of: count)
        let values = selection.keepsHighest ? Array(die.range.reversed()) : Array(die.range)

        // Going through the values in the order they are kept, the first dice found are those that are kept. Each
        // step has the chance of each number of dice found so far, and their total.
        let start = [[0.0: 1.0]] + Array(repeating: [:], count: count)
        let found = values.reduce(start) { found, value in
            // The dice not yet found are equally likely to have any of the values that remain.
            let chance = 1 / Double(selection.keepsHighest ? value : die.sides - value + 1)

            var next = Array(repeating: [Double: Double](), count: count + 1)
            for (dice, totals) in found.enumerated() where !totals.isEmpty {
                let remaining = count - dice
                for matching in 0...remaining {
                    let ways = (0..<matching).reduce(1.0) { $0 * Double(remaining - $1) / Double($1 + 1) }
                    let matchChance = ways * pow(chance, Double(matching))
                        * pow(1 - chance, Double(remaining - matching))
                    guard matchChance > 0 else { continue }

                    let added = Double(min(matching, max(kept - dice, 0)) * value)
                    for (total, totalChance) in totals {
                        next[dice + matching][total + added, default: 0] += totalChance * matchChance
                    }
                }
            }
            return next
        }

        chances = found[count]
    }

    /// Returns the distribution of the result of an operation with another notation, which is rolled separately.
    /// - Parameters:
    ///   - other: Distribution of the notation on the right-hand side of the operation.
    ///   - operation: Operation on a value of each.
    /// - Returns: `nil` if there are too many values.
    func applying(_ operation: Dice.Operation, with other: Self) -> Self? {
        guard Double(chances.count) * Double(other.chances.count) <= Self.maximumSteps else { return nil }
        return combined(with: other) { operation($0, $1) }
    }

    /// Returns the distribution of the result of combining each value with each of those of another distribution.
    /// - Parameters:
    ///   - other: Distribution to combine with.
    ///   - transform: Returns the result for a value of each.
    /// - Returns: Distribution of the results.
    private func combined(with other: Self, by transform: (Double, Double) -> Double) -> Self {
        Self(chances: chances.reduce(into: [:]) { results, element in
            for (value, chance) in other.chances {
                results[transform(element.key, value), default: 0] += element.value * chance
            }
        })
    }

    /// Returns the distribution of the result of changing each value.
    /// - Parameter transform: Returns the result for a value.
    /// - Returns: Distribution of the results.
    func map(_ transform: (Double) -> Double) -> Self {
        Self(chances: chances.reduce(into: [:]) { results, element in
            results[transform(element.key), default: 0] += element.value
        })
    }

    /// Returns the average result of changing each value.
    /// - Parameter transform: Returns the result for a value.
    /// - Returns: The average, before rounding.
    func mean(of transform: (Double) -> Double) -> Double {
        chances.reduce(0) { $0 + transform($1.key) * $1.value }
    }
}

extension Dice {
    /// Distribution of the values of the notation, or `nil` if it has too many to work out.
    var distribution: Distribution? {
        switch self {
        case let .dice(die, count, selection):
            guard let count = count.distribution else { return nil }
            return Distribution(die, count: count, selection: selection)
        case let .function(function, value):
            return value.distribution?.map { function($0) }
        case let .fixed(value):
            return Distribution(certain: value)
        case let .operation(operation, lhs, rhs):
            guard let lhs = lhs.distribution, let rhs = rhs.distribution else { return nil }
            return lhs.applying(operation, with: rhs)
        case let .variable(variable):
            return Distribution(certain: variable.defaultValue)
        }
    }
}
