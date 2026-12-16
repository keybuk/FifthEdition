//
//  Dice.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/25.
//

import Foundation

/// Dice notation.
///
/// Encodes dice to be rolled, and the arithmetic applied to the rolled total, as a tree. For example `"2d6 + 4"` is
/// an ``Operation/add`` operation on two ``Die/d6`` dice and the number four.
///
/// Notations can be built from the cases, or by combining them with operators, e.g. `.dice(.d6, count: 2) + 4`.
public indirect enum Dice: Equatable, Hashable, Sendable {
    /// Dice to be rolled, with the number of dice given by the notation in `count`.
    case dice(Die, count: Dice = 1)

    /// Fixed number.
    case fixed(Int)

    /// Two notations combined by an operation.
    case operation(Operation, Dice, Dice)

    /// Initialize a simple dice notation.
    /// - Parameters:
    ///   - die: Die to be rolled.
    ///   - count: Number of `die` to be rolled.
    ///   - modifier: Modifier to be added to or subtracted from the rolled total.
    public init(_ die: Die, count: Int = 1, modifier: Int = 0) {
        let dice = Self.dice(die, count: .fixed(count))
        self = if modifier > 0 {
            .operation(.add, dice, .fixed(modifier))
        } else if modifier < 0 {
            .operation(.subtract, dice, .fixed(-modifier))
        } else {
            dice
        }
    }
}

public extension Dice {
    /// Operation combining two notations.
    enum Operation: Equatable, Hashable, Sendable {
        case add
        case subtract

        /// Symbol of the operation in the string representation.
        fileprivate var symbol: String {
            switch self {
            case .add: "+"
            case .subtract: "-"
            }
        }
    }
}

extension Dice: ExpressibleByIntegerLiteral, ExpressibleByStringLiteral {
    /// Initialize a ``fixed(_:)`` from an integer literal.
    public init(integerLiteral value: Int) {
        self = .fixed(value)
    }

    /// Initialize from a string literal by parsing as a string.
    ///
    /// Intended for hardcoded strings that are known to be valid. It is a fatal error to provide a string that is
    /// not a dice notation; use ``init(string:)`` for a string that may not be.
    public init(stringLiteral value: String) {
        guard let dice = Self(string: value) else {
            fatalError("String literal must be a dice notation")
        }
        self = dice
    }
}

public extension Dice {
    /// Returns the notation with the sign of `operand` reversed.
    ///
    /// Dice with a fixed count, and fixed numbers, are negated in place so that negating `2d6` is `-2d6`;
    /// anything else is subtracted from zero.
    static prefix func - (operand: Self) -> Self {
        switch operand {
        case let .dice(die, .fixed(count)): .dice(die, count: .fixed(-count))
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
}

extension Dice: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        let (lhsTerms, rhsTerms) = (lhs.terms, rhs.terms)
        return if lhsTerms.lexicographicallyPrecedes(rhsTerms, by: { $0.precedes($1) }) {
            true
        } else if rhsTerms.lexicographicallyPrecedes(lhsTerms, by: { $0.precedes($1) }) {
            false
        } else {
            lhs.precedesByStructure(rhs)
        }
    }

    /// Returns whether this notation is ordered before another whose terms compare as equal.
    ///
    /// Dice are ordered by die, then count, and before numbers; operations come last.
    ///
    /// - Parameter other: Notation to compare with.
    /// - Returns: `true` if this notation is ordered before `other`.
    private func precedesByStructure(_ other: Self) -> Bool {
        switch (self, other) {
        case let (.dice(lhsDie, lhsCount), .dice(rhsDie, rhsCount)):
            if lhsDie != rhsDie { lhsDie < rhsDie } else { lhsCount < rhsCount }
        case let (.fixed(lhsValue), .fixed(rhsValue)):
            lhsValue < rhsValue
        case let (.operation(lhsOperation, lhsLhs, lhsRhs), .operation(rhsOperation, rhsLhs, rhsRhs)):
            if lhsOperation != rhsOperation {
                lhsOperation == .add
            } else if lhsLhs != rhsLhs {
                lhsLhs < rhsLhs
            } else {
                lhsRhs < rhsRhs
            }
        case (.dice, _), (.fixed, .operation): true
        default: false
        }
    }
}

extension Dice {
    /// Initialize a new dice notation from the given string.
    /// - Parameter string: The string representation of the dice notation.
    /// - Returns: `nil` if the string does not match the format of a dice notation.
    public init?(string: String) {
        var parser = Parser(remaining: string[...])
        guard let notation = parser.parseSum(), parser.remaining.isEmpty else { return nil }
        self = notation
    }

    /// Returns the string representation of the dice notation.
    var string: String {
        switch self {
        case let .dice(die, count):
            "\(count.isFixed ? count.string : "(\(count.string))")d\(die.sides)"
        case let .fixed(value):
            "\(value)"
        case let .operation(operation, lhs, rhs):
            "\(lhs.string) \(operation.symbol) \(rhs.isOperation ? "(\(rhs.string))" : rhs.string)"
        }
    }

    /// Parser of the string representation.
    private struct Parser {
        /// Part of the string not yet parsed.
        var remaining: Substring

        /// Parses operands separated by signs, with whitespace allowed around each.
        /// - Returns: The notation parsed, `nil` if a sum is not next.
        mutating func parseSum() -> Dice? {
            guard var notation = parseOperand() else { return nil }

            while let isSubtracted = parseSign() {
                guard let operand = parseOperand() else { return nil }
                notation = .operation(isSubtracted ? .subtract : .add, notation, operand)
            }

            return notation
        }

        /// Parses dice, a number, or a notation in parentheses, any of which may have a sign.
        /// - Returns: The notation parsed, `nil` if an operand is not next.
        private mutating func parseOperand() -> Dice? {
            let isNegative = parseSign() == true

            // A number or notation in parentheses is the count of dice when a die follows it.
            var operand: Dice?
            if remaining.first == "(" {
                guard let notation = parseParentheses() else { return nil }
                operand = notation
            } else {
                let digits = parseDigits()
                if !digits.isEmpty {
                    guard let value = Int(digits) else { return nil }
                    operand = .fixed(value)
                }
            }

            if let character = remaining.first, character == "d" || character == "D" {
                remaining.removeFirst()

                guard let die = Int(parseDigits()).flatMap(Die.init(sides:)) else { return nil }
                operand = .dice(die, count: operand ?? 1)
            }

            return operand.map { isNegative ? -$0 : $0 }
        }

        /// Parses a notation in parentheses.
        /// - Returns: The notation inside the parentheses, `nil` if there is none or they are not closed.
        private mutating func parseParentheses() -> Dice? {
            remaining.removeFirst()
            guard let notation = parseSum() else { return nil }

            remaining = remaining.drop(while: \.isWhitespace)
            guard remaining.first == ")" else { return nil }

            remaining.removeFirst()
            return notation
        }

        /// Parses a sign and the whitespace around it.
        /// - Returns: Whether the sign is negative, `nil` if there is no sign.
        private mutating func parseSign() -> Bool? {
            remaining = remaining.drop(while: \.isWhitespace)
            guard let character = remaining.first, "+-\u{2012}\u{2212}".contains(character) else { return nil }

            remaining = remaining.dropFirst().drop(while: \.isWhitespace)
            return character != "+"
        }

        /// Parses a run of digits.
        /// - Returns: The digits parsed, empty if none are next.
        private mutating func parseDigits() -> Substring {
            let digits = remaining.prefix(while: \.isWholeNumber)
            remaining = remaining[digits.endIndex...]
            return digits
        }
    }
}

extension Dice: CustomStringConvertible {
    public var description: String {
        switch self {
        case let .dice(die, count):
            "\(count.isFixed ? "\(count)" : "(\(count))")\(die)"
        case let .fixed(value):
            value.formatted(.number)
        case let .operation(operation, lhs, rhs):
            "\(lhs) \(operation.symbol) \(rhs.isOperation ? "(\(rhs))" : "\(rhs)")"
        }
    }
}

extension Dice: Rollable {
    /// Average roll, rounded towards zero.
    public var average: Int {
        let (dice, modifiers) = terms.reduce((0.0, 0.0)) { partialResult, term in
            let mean = term.isSubtracted ? -term.notation.mean : term.notation.mean
            return if term.notation.rollsDice {
                (partialResult.0 + mean, partialResult.1)
            } else {
                (partialResult.0, partialResult.1 + mean)
            }
        }
        return Int(dice.rounded(.towardZero)) + Int(modifiers.rounded(.towardZero))
    }

    /// The average roll, before rounding.
    private var mean: Double {
        switch self {
        case let .dice(die, count): count.mean * Double(die.sides + 1) / 2
        case let .fixed(value): Double(value)
        case let .operation(.add, lhs, rhs): lhs.mean + rhs.mean
        case let .operation(.subtract, lhs, rhs): lhs.mean - rhs.mean
        }
    }

    /// Range of possible rolls.
    public var range: ClosedRange<Int> {
        switch self {
        case let .dice(die, count):
            let counts = count.range
            let lowerBound = min(counts.lowerBound, counts.lowerBound * die.sides)
            let upperBound = max(counts.upperBound, counts.upperBound * die.sides)
            return lowerBound...upperBound
        case let .fixed(value):
            return value...value
        case let .operation(.add, lhs, rhs):
            return (lhs.range.lowerBound + rhs.range.lowerBound)...(lhs.range.upperBound + rhs.range.upperBound)
        case let .operation(.subtract, lhs, rhs):
            return (lhs.range.lowerBound - rhs.range.upperBound)...(lhs.range.upperBound - rhs.range.lowerBound)
        }
    }

    /// Returns a random roll using the given generator as a source for randomness.
    /// - Parameter generator: The random number generator to use when creating the roll.
    /// - Returns: A random value within ``range``.
    public func roll(using generator: inout some RandomNumberGenerator) -> Int {
        switch self {
        case let .dice(die, count):
            let rolledCount = count.roll(using: &generator)
            let total = (0..<abs(rolledCount)).reduce(0) { total, _ in total + die.roll(using: &generator) }
            return rolledCount < 0 ? -total : total
        case let .fixed(value):
            return value
        case let .operation(.add, lhs, rhs):
            return lhs.roll(using: &generator) + rhs.roll(using: &generator)
        case let .operation(.subtract, lhs, rhs):
            return lhs.roll(using: &generator) - rhs.roll(using: &generator)
        }
    }
}

extension Dice {
    /// Whether the notation is dice to be rolled.
    var isDice: Bool {
        if case .dice = self { true } else { false }
    }

    /// Whether the notation is a fixed number.
    var isFixed: Bool {
        if case .fixed = self { true } else { false }
    }

    /// Whether the notation is an operation combining two others.
    var isOperation: Bool {
        if case .operation = self { true } else { false }
    }

    /// Whether any dice are rolled.
    private var rollsDice: Bool {
        switch self {
        case .dice: true
        case .fixed: false
        case let .operation(_, lhs, rhs): lhs.rollsDice || rhs.rollsDice
        }
    }
}

extension Dice {
    /// A notation added to, or subtracted from, the result of a larger notation.
    ///
    /// The add and subtract operations at the root of a notation split it into terms, and a notation without
    /// them is a single term. For example `2d6 + 1d8 - 3` has the terms `2d6`, `1d8` and a subtracted `3`, while
    /// `2d6` has only itself. Terms are compared in turn to order notations, and averaged apart so that dice are
    /// rounded before modifiers are added.
    private struct Term {
        /// Notation added or subtracted.
        var notation: Dice

        /// Whether the notation is subtracted from the result, rather than added to it.
        var isSubtracted: Bool

        /// Largest value the term can contribute to the result.
        var maximum: Int {
            if isSubtracted { -notation.range.lowerBound } else { notation.range.upperBound }
        }

        /// Returns whether this term is ordered before another.
        ///
        /// Terms are ordered by the largest value they can contribute, then by the structure of their notation,
        /// with a subtracted term before the same term added.
        ///
        /// - Parameter other: Term to compare with.
        /// - Returns: `true` if this term is ordered before `other`.
        func precedes(_ other: Term) -> Bool {
            if maximum != other.maximum {
                maximum < other.maximum
            } else if notation != other.notation {
                notation.precedesByStructure(other.notation)
            } else {
                isSubtracted && !other.isSubtracted
            }
        }
    }

    /// Terms of the notation, split at the add and subtract operations at its root.
    private var terms: [Term] {
        terms(isSubtracted: false)
    }

    /// Returns the terms of the notation, split at the add and subtract operations at its root.
    /// - Parameter isSubtracted: Whether the notation is itself subtracted, which reverses the sign of its terms.
    /// - Returns: Terms of the notation, in the order written.
    private func terms(isSubtracted: Bool) -> [Term] {
        switch self {
        case let .operation(.add, lhs, rhs):
            lhs.terms(isSubtracted: isSubtracted) + rhs.terms(isSubtracted: isSubtracted)
        case let .operation(.subtract, lhs, rhs):
            lhs.terms(isSubtracted: isSubtracted) + rhs.terms(isSubtracted: !isSubtracted)
        default:
            [Term(notation: self, isSubtracted: isSubtracted)]
        }
    }
}
