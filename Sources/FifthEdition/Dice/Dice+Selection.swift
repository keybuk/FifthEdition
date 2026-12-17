//
//  Dice+Selection.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation

public extension Dice {
    /// Dice rolled that are added to the total, with the rest discarded.
    ///
    /// A selection of more dice than are rolled is of all of them.
    enum Selection: Equatable, Hashable, Sendable {
        /// Drops the given number of the highest dice rolled, e.g. `2d20dh1`.
        case dropHighest(Int)

        /// Drops the given number of the lowest dice rolled, e.g. `4d6dl1`.
        case dropLowest(Int)

        /// Keeps the given number of the highest dice rolled, e.g. `2d20kh1`.
        case keepHighest(Int)

        /// Keeps the given number of the lowest dice rolled, e.g. `2d20kl1`.
        case keepLowest(Int)
    }
}

extension Dice.Selection {
    /// Returns the string representation of the selection.
    var string: String {
        switch self {
        case let .dropHighest(count): "dh\(count)"
        case let .dropLowest(count): "dl\(count)"
        case let .keepHighest(count): "kh\(count)"
        case let .keepLowest(count): "kl\(count)"
        }
    }

    /// Whether the dice added to the total are the highest rolled, rather than the lowest.
    private var keepsHighest: Bool {
        switch self {
        case .dropLowest, .keepHighest: true
        case .dropHighest, .keepLowest: false
        }
    }

    /// Returns the number of dice added to the total.
    /// - Parameter count: Number of dice rolled.
    func keptCount(of count: Int) -> Int {
        switch self {
        case let .dropHighest(dropped), let .dropLowest(dropped): count - min(max(dropped, 0), count)
        case let .keepHighest(kept), let .keepLowest(kept): min(max(kept, 0), count)
        }
    }

    /// Returns the average total of the dice added.
    ///
    /// Each kept die adds one to the total for each value up to its own, so the total is the sum over each value
    /// of the number of kept dice that rolled at least that value.
    ///
    /// - Parameters:
    ///   - count: Number of dice rolled.
    ///   - die: Die rolled.
    func mean(of count: Int, _ die: Die) -> Double {
        let kept = keptCount(of: count)

        // Keeping every die is the same as rolling them all, and exact.
        if kept == count {
            return Double(count) * Double(die.sides + 1) / 2
        }

        return (1...die.sides).reduce(0.0) { total, value in
            // Chance of one die rolling at least the value.
            let chance = Double(die.sides - value + 1) / Double(die.sides)
            if chance == 1 {
                return total + Double(kept)
            }

            return (0...count).reduce(total) { total, rolled in
                // Chance of exactly this many dice rolling at least the value, from the binomial distribution.
                let logChance = lgamma(Double(count + 1)) - lgamma(Double(rolled + 1))
                    - lgamma(Double(count - rolled + 1))
                    + Double(rolled) * log(chance) + Double(count - rolled) * log(1 - chance)
                let keptRolled = if keepsHighest { min(kept, rolled) } else { max(kept - (count - rolled), 0) }
                return total + Double(keptRolled) * exp(logChance)
            }
        }
    }

    /// Returns whether this selection is ordered before another, lowest dice before highest, then drop before
    /// keep, then by the number of dice.
    func precedes(_ other: Self) -> Bool {
        switch (self, other) {
        case let (.dropHighest(lhs), .dropHighest(rhs)),
             let (.dropLowest(lhs), .dropLowest(rhs)),
             let (.keepHighest(lhs), .keepHighest(rhs)),
             let (.keepLowest(lhs), .keepLowest(rhs)):
            lhs < rhs
        case (.dropHighest, _),
             (.keepLowest, .dropLowest), (.keepLowest, .keepHighest),
             (.dropLowest, .keepHighest):
            true
        default: false
        }
    }

    /// Returns the dice added to the total.
    /// - Parameter rolls: Value of each die rolled.
    func selecting(from rolls: [Int]) -> ArraySlice<Int> {
        let kept = keptCount(of: rolls.count)
        return keepsHighest ? rolls.sorted().suffix(kept) : rolls.sorted().prefix(kept)
    }
}
