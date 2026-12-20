//
//  Dice+Parsing.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation

extension Dice {
    /// Initialize a new dice notation from the given string.
    ///
    /// The format of the string is described in the documentation of ``Dice``.
    ///
    /// - Parameter string: The string representation of the dice notation.
    /// - Returns: `nil` if the string does not match the format of a dice notation.
    public init?(string: String) {
        var parser = Parser(remaining: string[...])
        guard let notation = parser.parseNotation(), parser.remaining.isEmpty else { return nil }
        self = notation
    }

    /// Returns the string representation of the dice notation.
    var string: String {
        switch self {
        case let .dice(die, count, selection):
            "\(count.isFixed ? count.string : "(\(count.string))")d\(die.sides)\(selection?.string ?? "")"
        case let .function(function, value):
            "\(function.rawValue)(\(value.string))"
        case let .fixed(value):
            if let integer = Int(exactly: value) { "\(integer)" } else { "\(value)" }
        case let .operation(operation, lhs, rhs):
            [
                lhs.precedence < precedence ? "(\(lhs.string))" : lhs.string,
                operation.symbol,
                rhs.precedence <= precedence ? "(\(rhs.string))" : rhs.string,
            ].joined(separator: " ")
        case let .variable(variable):
            variable.string
        }
    }

    /// Parser of the string representation.
    private struct Parser {
        /// Part of the string not yet parsed.
        var remaining: Substring

        /// Parses a notation of any kind.
        ///
        /// Parsing starts at the lowest precedence, since a notation of that precedence can also be any notation
        /// of a higher one.
        ///
        /// - Returns: The notation parsed, `nil` if a notation is not next.
        mutating func parseNotation() -> Dice? {
            parseAdditive()
        }

        /// Parses a notation of additive precedence or higher.
        ///
        /// That is one or more notations of multiplicative precedence or higher, joined by addition and
        /// subtraction signs with whitespace allowed around each. With no signs it is that one notation alone, so
        /// `2d6` and `2d6 × 3` are parsed here as well as `2d6 × 3 + 1`.
        ///
        /// - Returns: The notation parsed, `nil` if a notation is not next.
        private mutating func parseAdditive() -> Dice? {
            guard var notation = parseMultiplicative() else { return nil }

            while let sign = parseOperator(anyOf: "+-\u{2012}\u{2212}") {
                guard let rhs = parseMultiplicative() else { return nil }
                notation = .operation(sign == "+" ? .add : .subtract, notation, rhs)
            }

            return notation
        }

        /// Parses a notation of multiplicative precedence or higher.
        ///
        /// That is one or more notations of primary precedence, joined by multiplication and division signs with
        /// whitespace allowed around each. With no signs it is that one notation alone.
        ///
        /// - Returns: The notation parsed, `nil` if a notation is not next.
        private mutating func parseMultiplicative() -> Dice? {
            guard var notation = parsePrimary() else { return nil }

            while let sign = parseOperator(anyOf: "×xX*/÷") {
                guard let rhs = parsePrimary() else { return nil }
                notation = .operation(sign == "/" || sign == "÷" ? .divide : .multiply, notation, rhs)
            }

            return notation
        }

        /// Parses a notation of primary precedence, which is dice, a number, a variable, a function, or a notation in
        /// parentheses, any of which may have a sign.
        ///
        /// Anything else has to be inside parentheses to be parsed here, which is what makes it bind more tightly
        /// than an operation.
        ///
        /// - Returns: The notation parsed, `nil` if a notation of primary precedence is not next.
        private mutating func parsePrimary() -> Dice? {
            let isNegative = parseOperator(anyOf: "+-\u{2012}\u{2212}").map { $0 != "+" } ?? false

            // A number, variable, function or notation in parentheses is the count of dice when a die follows it.
            var primary: Dice?
            if let function = Function.allCases.first(where: { remaining.hasPrefix("\($0.rawValue)(") }) {
                remaining.removeFirst(function.rawValue.count)

                guard let notation = parseParentheses() else { return nil }
                primary = .function(function, notation)
            } else if remaining.first == "(" {
                guard let notation = parseParentheses() else { return nil }
                primary = notation
            } else if remaining.hasPrefix("#$prompt_number:") {
                guard let prompt = parsePrompt() else { return nil }
                primary = .variable(.prompt(prompt))
            } else if let variable = Variable.named.first(where: { remaining.hasPrefix($0.string) }) {
                remaining.removeFirst(variable.string.count)
                primary = .variable(variable)
            } else if remaining.first?.isWholeNumber == true {
                guard let value = parseFixed() else { return nil }
                primary = .fixed(value)
            }

            if let character = remaining.first, character == "d" || character == "D" {
                remaining.removeFirst()

                guard let die = Int(parseDigits()).flatMap(Die.init(sides:)) else { return nil }
                primary = .dice(die, count: primary ?? 1, selection: parseSelection())
            }

            return primary.map { isNegative ? -$0 : $0 }
        }

        /// Parses a notation in parentheses.
        ///
        /// The notation inside can be of any kind, whatever the precedence of the operation the parentheses are a
        /// side of.
        ///
        /// - Returns: The notation inside the parentheses, `nil` if there is none or they are not closed.
        private mutating func parseParentheses() -> Dice? {
            remaining.removeFirst()
            guard let notation = parseNotation() else { return nil }

            remaining = remaining.drop(while: \.isWhitespace)
            guard remaining.first == ")" else { return nil }

            remaining.removeFirst()
            return notation
        }

        /// Parses a prompt, written as its options between `#$prompt_number:` and `$#`.
        /// - Returns: The prompt parsed, `nil` if it has no end or its options are not valid.
        private mutating func parsePrompt() -> Prompt? {
            remaining.removeFirst("#$prompt_number:".count)
            guard let end = remaining.range(of: "$#") else { return nil }

            let prompt = Prompt(string: String(remaining[..<end.lowerBound]))
            remaining = remaining[end.upperBound...]
            return prompt
        }

        /// Parses a selection of the dice rolled, e.g. `kh1`, if one is next.
        ///
        /// Keep is of the highest dice and drop of the lowest unless `h` or `l` follows, and of one die unless a
        /// number follows.
        /// - Returns: The selection parsed, `nil` if one is not next.
        private mutating func parseSelection() -> Selection? {
            guard let rule = remaining.first, rule == "k" || rule == "d" else { return nil }
            remaining.removeFirst()

            var end: Character?
            if let next = remaining.first, next == "h" || next == "l" {
                end = next
                remaining.removeFirst()
            }

            // A number too large for `Int` selects every die, as the largest `Int` does.
            let digits = parseDigits()
            let count = if digits.isEmpty { 1 } else { Int(digits) ?? .max }
            return switch (rule, end ?? (rule == "k" ? "h" : "l")) {
            case ("d", "h"): .dropHighest(count)
            case ("d", _): .dropLowest(count)
            case ("k", "h"): .keepHighest(count)
            default: .keepLowest(count)
            }
        }

        /// Parses one of a set of operator characters and the whitespace around it.
        /// - Parameter operators: Characters accepted as the operator.
        /// - Returns: The operator, `nil` if none of them is next.
        private mutating func parseOperator(anyOf operators: String) -> Character? {
            remaining = remaining.drop(while: \.isWhitespace)
            guard let character = remaining.first, operators.contains(character) else { return nil }

            remaining = remaining.dropFirst().drop(while: \.isWhitespace)
            return character
        }

        /// Parses a fixed number, which may have thousands separators and a decimal fraction.
        /// - Returns: The number parsed, `nil` if the whole part is too large for `Int`.
        private mutating func parseFixed() -> Double? {
            var digits = String(parseDigits())

            // A comma is a thousands separator only when exactly three digits follow it.
            while remaining.first == "," {
                let group = remaining.dropFirst().prefix(while: \.isWholeNumber)
                guard group.count == 3 else { break }

                digits += group
                remaining = remaining[group.endIndex...]
            }

            guard let whole = Int(digits) else { return nil }

            // A period is a decimal point only when a digit follows it.
            guard remaining.first == ".", remaining.dropFirst().first?.isWholeNumber == true else {
                return Double(whole)
            }

            remaining.removeFirst()
            return Double("\(whole).\(parseDigits())")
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
