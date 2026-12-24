//
//  MagicVariant+AmountChange.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension MagicVariant {
    /// How an amount of an item changes when it gets the magic of a variant.
    enum AmountChange: Equatable, Hashable, Sendable {
        /// The amount and some more.
        case adding(Double)

        /// So many times the amount.
        case multiplying(Double)
    }
}

public extension MagicVariant.AmountChange {
    /// Returns an amount with the change made.
    /// - Parameter amount: Amount to change.
    /// - Returns: The changed amount.
    func applied(to amount: Double) -> Double {
        switch self {
        case let .adding(addend): amount + addend
        case let .multiplying(multiplier): amount * multiplier
        }
    }
}

extension MagicVariant.AmountChange {
    /// Creates a change from an expression.
    /// - Parameters:
    ///   - string: Expression, such as `[[baseItem.value]] + 50000`.
    ///   - property: Name of the property of the item that it changes, such as `value`.
    init?(string: String, property: String) {
        let variable = "[[baseItem.\(property)]] "
        guard string.hasPrefix(variable) else { return nil }

        let parts = string.dropFirst(variable.count).split(separator: " ")
        guard parts.count == 2, let amount = Double(parts[1]) else { return nil }

        switch parts[0] {
        case "+": self = .adding(amount)
        case "*": self = .multiplying(amount)
        default: return nil
        }
    }

    /// Returns the change as an expression.
    /// - Parameter property: Name of the property of the item that it changes, such as `value`.
    /// - Returns: The expression that ``init(string:property:)`` creates the change from.
    func string(property: String) -> String {
        let (symbol, amount) = switch self {
        case let .adding(addend): ("+", addend)
        case let .multiplying(multiplier): ("*", multiplier)
        }
        // A whole number is written without a decimal point.
        let number = Int(exactly: amount).map { String($0) } ?? String(amount)
        return "[[baseItem.\(property)]] \(symbol) \(number)"
    }
}
