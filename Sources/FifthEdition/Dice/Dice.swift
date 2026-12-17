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
    ///
    /// Only some of the dice rolled are added to the total when `selection` is given, e.g. the highest of two for
    /// `.dice(.d20, count: 2, selection: .keepHighest(1))`.
    case dice(Die, count: Dice = 1, selection: Selection? = nil)

    /// Function applied to the value of a notation.
    case function(Function, Dice)

    /// Fixed number.
    case fixed(Double)

    /// Two notations combined by an operation.
    case operation(Operation, Dice, Dice)

    /// Value that is not known until the dice are rolled, such as the roller's Proficiency Bonus.
    case variable(Variable)

    /// Initialize a simple dice notation.
    /// - Parameters:
    ///   - die: Die to be rolled.
    ///   - count: Number of `die` to be rolled.
    ///   - modifier: Modifier to be added to or subtracted from the rolled total.
    public init(_ die: Die, count: Int = 1, modifier: Int = 0) {
        let dice = Self.dice(die, count: .fixed(Double(count)))
        self = if modifier > 0 {
            .operation(.add, dice, .fixed(Double(modifier)))
        } else if modifier < 0 {
            .operation(.subtract, dice, .fixed(Double(-modifier)))
        } else {
            dice
        }
    }
}

extension Dice: ExpressibleByFloatLiteral, ExpressibleByIntegerLiteral, ExpressibleByStringLiteral {
    /// Initialize a ``fixed(_:)`` from a floating-point literal.
    public init(floatLiteral value: Double) {
        self = .fixed(value)
    }

    /// Initialize a ``fixed(_:)`` from an integer literal.
    public init(integerLiteral value: Int) {
        self = .fixed(Double(value))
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

extension Dice: CustomStringConvertible {
    public var description: String {
        switch self {
        case let .dice(die, count, selection):
            "\(count.isFixed ? "\(count)" : "(\(count))")\(die)\(selection?.string ?? "")"
        case let .function(function, value):
            "\(function.rawValue)(\(value))"
        case let .fixed(value):
            value.formatted(.number)
        case let .operation(operation, lhs, rhs):
            [
                lhs.precedence < precedence ? "(\(lhs))" : "\(lhs)",
                operation.symbol,
                rhs.precedence <= precedence ? "(\(rhs))" : "\(rhs)",
            ].joined(separator: " ")
        case let .variable(.prompt(prompt)):
            prompt.title
        case let .variable(variable):
            variable.string
        }
    }
}

extension Dice {
    /// Whether the notation is dice to be rolled.
    var isDice: Bool {
        if case .dice = self { true } else { false }
    }

    /// Whether the notation is a function applied to another.
    var isFunction: Bool {
        if case .function = self { true } else { false }
    }

    /// Whether the notation is a fixed number.
    var isFixed: Bool {
        if case .fixed = self { true } else { false }
    }

    /// Whether the notation is an operation combining two others.
    var isOperation: Bool {
        if case .operation = self { true } else { false }
    }

    /// Whether the notation is a variable.
    var isVariable: Bool {
        if case .variable = self { true } else { false }
    }
}
