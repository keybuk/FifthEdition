//
//  Arithmetic.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

/// Arithmetic over numbers and named values.
///
/// ## Format
/// Numbers, such as `2` or `2.5`, and names, such as `str` or `size_mult`, joined by `+`, `-`, `*` and `/`, which
/// apply `*` and `/` first and otherwise left to right. A number or name may have a sign before
/// it. There are no parentheses, and spaces are ignored.
struct Arithmetic: Equatable, Hashable, Sendable {
    /// Parts of the arithmetic, in order.
    var tokens: [Token]

    /// Creates arithmetic from a string.
    /// - Parameter string: Arithmetic to parse.
    /// - Returns: The arithmetic, or `nil` when `string` holds a character that is not part of a number, name or
    ///   operator.
    init?(_ string: String) {
        var tokens: [Token] = []
        var remainder = Substring(string).drop { $0 == " " }
        while let character = remainder.first {
            if "+-*/".contains(character) {
                tokens.append(.operator(character))
                remainder = remainder.dropFirst()
            } else if character.isNumber || character == "." {
                let number = remainder.prefix { $0.isNumber || $0 == "." }
                guard let value = Double(number) else { return nil }
                tokens.append(.number(value))
                remainder = remainder.dropFirst(number.count)
            } else if character.isLetter || character == "_" {
                let name = remainder.prefix { $0.isLetter || $0.isNumber || $0 == "_" }
                tokens.append(.name(String(name)))
                remainder = remainder.dropFirst(name.count)
            } else {
                return nil
            }
            remainder = remainder.drop { $0 == " " }
        }
        self.tokens = tokens
    }

    /// Returns the result of the arithmetic.
    /// - Parameter values: Value of each name.
    /// - Returns: The result, or `nil` when the arithmetic is not valid, or uses a name without a value.
    func result(with values: [String: Double]) -> Double? {
        // 5etools evaluates the arithmetic in JavaScript, with the same precedence.
        var parser = Parser(tokens: tokens[...], values: values)
        guard let result = parser.sum(), parser.tokens.isEmpty else { return nil }
        return result
    }
}

extension Arithmetic {
    /// Part of arithmetic.
    enum Token: Equatable, Hashable, Sendable {
        /// Name of a value.
        case name(String)

        /// Number.
        case number(Double)

        /// Operator, one of `+`, `-`, `*` and `/`.
        case `operator`(Character)
    }
}

private extension Arithmetic {
    /// Parser of arithmetic, consuming its tokens.
    struct Parser {
        /// Tokens not yet parsed.
        var tokens: ArraySlice<Token>

        /// Value of each name.
        var values: [String: Double]

        /// Parses terms added and subtracted.
        /// - Returns: The value, or `nil` when not valid.
        mutating func sum() -> Double? {
            guard var value = product() else { return nil }
            while case let .operator(character)? = tokens.first, character == "+" || character == "-" {
                tokens.removeFirst()
                guard let operand = product() else { return nil }
                value = character == "+" ? value + operand : value - operand
            }
            return value
        }

        /// Parses factors multiplied and divided.
        /// - Returns: The value, or `nil` when not valid.
        mutating func product() -> Double? {
            guard var value = factor() else { return nil }
            while case let .operator(character)? = tokens.first, character == "*" || character == "/" {
                tokens.removeFirst()
                guard let operand = factor() else { return nil }
                value = character == "*" ? value * operand : value / operand
            }
            return value
        }

        /// Parses a number or name, with any signs before it.
        /// - Returns: The value, or `nil` when not valid.
        mutating func factor() -> Double? {
            switch tokens.popFirst() {
            case let .number(number)?: number
            case let .name(name)?: values[name]
            case .operator("+")?: factor()
            case .operator("-")?: if let value = factor() { -value } else { nil }
            case .operator?, nil: nil
            }
        }
    }
}
