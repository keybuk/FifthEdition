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
/// Notations can be built from the cases, or by combining them with operators, e.g. `2 * .d6 + 4`.
///
/// Multiplying a ``Die`` by a number, or by another die, gives the number of dice, while multiplying a notation that is
/// rolled multiplies its result:
///
/// | Operators | Notation |
/// | --- | --- |
/// | `2 * .d6` or `.d6 * 2` | `2d6` |
/// | `.d4 * .d6` | `(1d4)d6` |
/// | `.dice(.d6) * 2` | `1d6 × 2` |
/// | `.dice(.d4) * .d6` | `1d4 × 1d6` |
///
/// See <doc:RollingDice> for how to roll a notation, and fill in its variables.
///
/// ## Format
///
/// ``init(string:)`` parses a notation from a string, which is also how a notation is decoded. The string is one or
/// more of the following parts, combined by operators.
///
/// ### Dice
///
/// Dice are written as `2d6`: the number of dice, `d` or `D`, and the number of sides of the die, which can be any
/// whole number from one. Without a number of dice, as in `d20`, one is rolled.
///
/// The number of dice can also be a variable, a function or a notation in parentheses, as in `PBd6` or
/// `(summonSpellLevel - 4)d4`, with nothing between it and the `d`.
///
/// A selection of the dice rolled can follow the sides, with a number of dice that is one when not given:
///
/// | Selection | Meaning | Example |
/// | --- | --- | --- |
/// | `kh` or `k` | Keeps the highest dice. | `2d20kh1`, `2d20k` |
/// | `kl` | Keeps the lowest dice. | `2d20kl1` |
/// | `dl` or `d` | Drops the lowest dice. | `4d6dl1`, `4d6d` |
/// | `dh` | Drops the highest dice. | `2d20dh1` |
///
/// ### Numbers
///
/// A fixed number is written in digits, and can have commas as thousands separators and a decimal fraction, as in
/// `10`, `1,000` or `2.5`. A comma is only a separator when exactly three digits follow it, and a period only a
/// decimal point when a digit does.
///
/// ### Variables
///
/// | Variable | Written as |
/// | --- | --- |
/// | ``Variable/proficiencyBonus`` | `PB` |
/// | ``Variable/prompt(_:)`` | `#$prompt_number:title=Enter a Number$#` |
/// | ``Variable/spellcastingModifier`` | `{{spellcasting_mod}}` |
/// | ``Variable/summonClassLevel`` | `summonClassLevel` |
/// | ``Variable/summonSpellLevel`` | `summonSpellLevel` |
///
/// A prompt has options between its `#$prompt_number:` and `$#`, each a name and value joined by `=` and separated
/// from the next by a comma, as in `#$prompt_number:title=Enter a Number,default=1,min=0,max=10$#`. The `title` is
/// required, while `default`, `min` and `max` are whole numbers that can be left out. No other option is allowed,
/// and since commas separate the options a title cannot contain one.
///
/// ### Functions
///
/// A function is written as its name followed by a notation in parentheses, as in `ceil(2d6 / 2)`:
///
/// | Function | Written as |
/// | --- | --- |
/// | ``Function/ceiling`` | `ceil(`…`)` |
/// | ``Function/floor`` | `floor(`…`)` |
/// | ``Function/round`` | `round(`…`)` |
///
/// ### Operators
///
/// | Operation | Written as |
/// | --- | --- |
/// | ``Operation/add`` | `+` |
/// | ``Operation/subtract`` | `-`, or the figure dash `‒` or minus sign `−` |
/// | ``Operation/multiply`` | `×`, `x`, `X` or `*` |
/// | ``Operation/divide`` | `/` or `÷` |
///
/// Multiplication and division are applied before addition and subtraction, and operations of the same precedence
/// from left to right, so that `1 + 2d6 × 3 - 4` is `(1 + (2d6 × 3)) - 4`. A notation in parentheses is applied
/// first, as in `(2d6 + 1) × 10`.
///
/// Any part can have a `+` or `-` sign before it, as in `-2d6` or `4 + -1`.
///
/// ### Whitespace
///
/// Whitespace is allowed at the start and end of the string, around each operator, after a sign, and inside
/// parentheses. It is not allowed within dice, numbers, variables, or between the name of a function and its
/// parentheses.
///
/// ### String Representation
///
/// A notation is encoded in the same format, written one way: operators are `+`, `-`, `×` and `/` with a space on
/// each side, dice always have their number and a lowercase `d`, a number of dice that is not a fixed number is
/// in parentheses, a selection is written in full as in `kh1`, numbers have no thousands separators, and other
/// parentheses are only used where they are needed.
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
