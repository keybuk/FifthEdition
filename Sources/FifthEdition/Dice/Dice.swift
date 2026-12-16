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

public extension Dice {
    /// Function applied to the value of a notation.
    enum Function: String, CaseIterable, Equatable, Hashable, Sendable {
        /// Rounds up to a whole number.
        case ceiling = "ceil"

        /// Rounds down to a whole number.
        case floor

        /// Rounds to the nearest whole number.
        case round

        /// Returns the result of the function on a value.
        fileprivate func callAsFunction(_ value: Double) -> Double {
            switch self {
            case .ceiling: value.rounded(.up)
            case .floor: value.rounded(.down)
            case .round: value.rounded()
            }
        }
    }
}

public extension Dice {
    /// Operation combining two notations.
    ///
    /// Operations are in order of precedence, lowest first, and compare in that order.
    enum Operation: Comparable, Equatable, Hashable, Sendable {
        case add
        case subtract
        case multiply
        case divide

        /// Symbol of the operation in the string representation.
        fileprivate var symbol: String {
            switch self {
            case .add: "+"
            case .subtract: "-"
            case .multiply: "×"
            case .divide: "/"
            }
        }

        /// Returns the result of the operation on two values.
        /// - Parameters:
        ///   - lhs: Value on the left-hand side of the operation.
        ///   - rhs: Value on the right-hand side of the operation.
        /// - Returns: The result, with division by zero giving zero.
        fileprivate func callAsFunction(_ lhs: Double, _ rhs: Double) -> Double {
            switch self {
            case .add: lhs + rhs
            case .subtract: lhs - rhs
            case .multiply: lhs * rhs
            case .divide: rhs == 0 ? 0 : lhs / rhs
            }
        }
    }
}

extension Dice {
    /// How tightly a notation binds when it is one side of an operation, lowest first.
    enum Precedence: Comparable {
        /// An addition or subtraction.
        case additive

        /// A multiplication or division.
        case multiplicative

        /// Anything that is not an operation, such as dice or a fixed number.
        case primary
    }
}

public extension Dice {
    /// Number the roller is asked for.
    struct Prompt: Equatable, Hashable, Sendable {
        /// Number used when none is given.
        public var defaultValue: Int?

        /// Largest number that may be given.
        public var maximum: Int?

        /// Smallest number that may be given.
        public var minimum: Int?

        /// Text asking for the number.
        public var title: String

        public init(title: String, defaultValue: Int? = nil, minimum: Int? = nil, maximum: Int? = nil) {
            self.defaultValue = defaultValue
            self.maximum = maximum
            self.minimum = minimum
            self.title = title
        }
    }
}

extension Dice.Prompt {
    /// Initialize a prompt from the given string.
    /// - Parameter string: The string representation of the options of the prompt, e.g. `"title=Enter a Number"`.
    /// - Returns: `nil` if the string has no title, or has an option that is not known.
    init?(string: String) {
        let options = string.split(separator: ",").map { $0.split(separator: "=", maxSplits: 1) }
        guard options.allSatisfy({ $0.count == 2 && ["default", "max", "min", "title"].contains(String($0[0])) }),
              let title = options.last(where: { $0[0] == "title" })?[1]
        else { return nil }

        let number = { (name: String) in options.last { $0[0] == name }.flatMap { Int($0[1]) } }
        self.init(
            title: String(title),
            defaultValue: number("default"),
            minimum: number("min"),
            maximum: number("max"),
        )
    }

    /// Returns the string representation of the options of the prompt.
    var string: String {
        [
            "title=\(title)",
            defaultValue.map { "default=\($0)" },
            minimum.map { "min=\($0)" },
            maximum.map { "max=\($0)" },
        ].compactMap(\.self).joined(separator: ",")
    }
}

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
    fileprivate var keepsHighest: Bool {
        switch self {
        case .dropLowest, .keepHighest: true
        case .dropHighest, .keepLowest: false
        }
    }

    /// Returns the number of dice added to the total.
    /// - Parameter count: Number of dice rolled.
    fileprivate func keptCount(of count: Int) -> Int {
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
    fileprivate func mean(of count: Int, _ die: Die) -> Double {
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
    fileprivate func precedes(_ other: Self) -> Bool {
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
    fileprivate func selecting(from rolls: [Int]) -> ArraySlice<Int> {
        let kept = keptCount(of: rolls.count)
        return keepsHighest ? rolls.sorted().suffix(kept) : rolls.sorted().prefix(kept)
    }
}

public extension Dice {
    /// Value that is not known until the dice are rolled.
    enum Variable: Equatable, Hashable, Sendable {
        /// Proficiency Bonus of the roller.
        case proficiencyBonus

        /// Number the roller is asked for.
        case prompt(Prompt)

        /// Spellcasting ability modifier of the caster of the spell.
        case spellcastingModifier

        /// Class level of the summoner of the creature rolling.
        case summonClassLevel

        /// Level of the spell that summoned the creature rolling.
        case summonSpellLevel
    }
}

extension Dice.Variable {
    /// Variables with a fixed string representation.
    fileprivate static let named: [Self] = [
        .proficiencyBonus,
        .spellcastingModifier,
        .summonClassLevel,
        .summonSpellLevel,
    ]

    /// Returns the string representation of the variable.
    var string: String {
        switch self {
        case .proficiencyBonus: "PB"
        case let .prompt(prompt): "#$prompt_number:\(prompt.string)$#"
        case .spellcastingModifier: "{{spellcasting_mod}}"
        case .summonClassLevel: "summonClassLevel"
        case .summonSpellLevel: "summonSpellLevel"
        }
    }

    /// Value used for the variable when none has been given.
    fileprivate var defaultValue: Double {
        if case let .prompt(prompt) = self { Double(prompt.defaultValue ?? 0) } else { 0 }
    }
}

public extension Dice {
    /// Variables the notation depends on.
    var variables: Set<Variable> {
        switch self {
        case let .dice(_, count, _): count.variables
        case let .function(_, value): value.variables
        case .fixed: []
        case let .operation(_, lhs, rhs): lhs.variables.union(rhs.variables)
        case let .variable(variable): [variable]
        }
    }

    /// Returns the notation with variables replaced by their values.
    ///
    /// Variables without a value in `values` are left in place. When rolled, those count as the default value of a
    /// ``Variable/prompt(_:)``, or zero.
    ///
    /// - Parameter values: Value of each variable to replace.
    func resolving(_ values: [Variable: Int]) -> Self {
        switch self {
        case let .dice(die, count, selection):
            .dice(die, count: count.resolving(values), selection: selection)
        case let .function(function, value):
            .function(function, value.resolving(values))
        case .fixed:
            self
        case let .operation(operation, lhs, rhs):
            .operation(operation, lhs.resolving(values), rhs.resolving(values))
        case let .variable(variable):
            values[variable].map { Self.fixed(Double($0)) } ?? self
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

public extension Dice {
    /// Returns the notation with the sign of `operand` reversed.
    ///
    /// Dice with a fixed count, and fixed numbers, are negated in place so that negating `2d6` is `-2d6`;
    /// anything else is subtracted from zero.
    static prefix func - (operand: Self) -> Self {
        switch operand {
        case let .dice(die, .fixed(count), selection): .dice(die, count: .fixed(-count), selection: selection)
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

    /// Returns the notation multiplying `lhs` by `rhs`.
    static func * (lhs: Self, rhs: Self) -> Self {
        .operation(.multiply, lhs, rhs)
    }

    /// Returns the notation dividing `lhs` by `rhs`.
    static func / (lhs: Self, rhs: Self) -> Self {
        .operation(.divide, lhs, rhs)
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
    /// Dice are ordered by die, then count, then selection, and before numbers; variables and functions follow,
    /// and operations come last, in order of precedence.
    ///
    /// - Parameter other: Notation to compare with.
    /// - Returns: `true` if this notation is ordered before `other`.
    private func precedesByStructure(_ other: Self) -> Bool {
        switch (self, other) {
        case let (.dice(lhsDie, lhsCount, lhsSelection), .dice(rhsDie, rhsCount, rhsSelection)):
            if lhsDie != rhsDie {
                lhsDie < rhsDie
            } else if lhsCount != rhsCount {
                lhsCount < rhsCount
            } else if let lhsSelection, let rhsSelection {
                lhsSelection.precedes(rhsSelection)
            } else {
                lhsSelection == nil && rhsSelection != nil
            }
        case let (.function(lhsFunction, lhsValue), .function(rhsFunction, rhsValue)):
            if lhsFunction != rhsFunction { lhsFunction.rawValue < rhsFunction.rawValue } else { lhsValue < rhsValue }
        case let (.fixed(lhsValue), .fixed(rhsValue)):
            lhsValue < rhsValue
        case let (.operation(lhsOperation, lhsLhs, lhsRhs), .operation(rhsOperation, rhsLhs, rhsRhs)):
            if lhsOperation != rhsOperation {
                lhsOperation < rhsOperation
            } else if lhsLhs != rhsLhs {
                lhsLhs < rhsLhs
            } else {
                lhsRhs < rhsRhs
            }
        case let (.variable(lhsVariable), .variable(rhsVariable)):
            lhsVariable.string < rhsVariable.string
        case (.dice, _),
             (.fixed, .variable), (.fixed, .function), (.fixed, .operation),
             (.variable, .function), (.variable, .operation),
             (.function, .operation):
            true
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

            let end = remaining.first.flatMap { $0 == "h" || $0 == "l" ? $0 : nil }
            if end != nil {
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
    private var bounds: ClosedRange<Double> {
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

    /// How tightly the notation binds when it is one side of an operation.
    ///
    /// The left-hand side of an operation needs parentheses when its precedence is lower than that of the
    /// operation, and the right-hand side when its precedence is lower or the same.
    var precedence: Precedence {
        switch self {
        case .operation(.add, _, _), .operation(.subtract, _, _): .additive
        case .operation(.multiply, _, _), .operation(.divide, _, _): .multiplicative
        default: .primary
        }
    }

    /// Whether any dice are rolled.
    private var rollsDice: Bool {
        switch self {
        case .dice: true
        case let .function(_, value): value.rollsDice
        case .fixed: false
        case let .operation(_, lhs, rhs): lhs.rollsDice || rhs.rollsDice
        case .variable: false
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
        var largestValue: Double {
            if isSubtracted { -notation.bounds.lowerBound } else { notation.bounds.upperBound }
        }

        /// Returns whether this term is ordered before another.
        ///
        /// Terms are ordered by the largest value they can contribute, then by the structure of their notation,
        /// with a subtracted term before the same term added.
        ///
        /// - Parameter other: Term to compare with.
        /// - Returns: `true` if this term is ordered before `other`.
        func precedes(_ other: Term) -> Bool {
            if largestValue != other.largestValue {
                largestValue < other.largestValue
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
