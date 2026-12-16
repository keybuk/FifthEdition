//
//  DiceNotation.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/25.
//

import RegexBuilder

/// Something that can be rolled.
public protocol Rollable {
    /// Average roll, rounded towards zero.
    var average: Int { get }

    /// Range of possible rolls.
    var range: ClosedRange<Int> { get }

    /// Returns a random roll.
    /// - Returns: A random value within ``range``.
    func roll() -> Int

    /// Returns a random roll using the given generator as a source for randomness.
    /// - Parameter generator: The random number generator to use when creating the roll.
    /// - Returns: A random value within ``range``.
    func roll(using generator: inout some RandomNumberGenerator) -> Int
}

public extension Rollable {
    func roll() -> Int {
        var generator = SystemRandomNumberGenerator()
        return roll(using: &generator)
    }
}

/// Die to be rolled.
///
/// Can represent those both in and out of jail, and those that exist in unusual dimensions.
public struct Die: Equatable, Hashable, Sendable {
    /// Number of sides.
    public let sides: Int

    /// Initialize a die.
    /// - Parameter sides: Number of sides.
    /// - Returns: `nil` if `sides` is less than one.
    public init?(sides: Int) {
        guard sides >= 1 else { return nil }
        self.sides = sides
    }

    fileprivate init(uncheckedSides sides: Int) {
        self.sides = sides
    }

    /// A one-sided die.
    ///
    /// The damage of an unarmed strike, and the only die that never disappoints.
    public static let d1 = Die(uncheckedSides: 1)

    /// A two-sided die.
    ///
    /// Usually a coin, flipped to settle what a longer argument would not.
    public static let d2 = Die(uncheckedSides: 2)

    /// A three-sided die.
    ///
    /// Not found in any dice bag; roll a d6 and halve it, rounding up and trying not to think about it.
    public static let d3 = Die(uncheckedSides: 3)

    /// A four-sided die.
    ///
    /// Damage dealt by daggers, and by the die itself when stepped on.
    public static let d4 = Die(uncheckedSides: 4)

    /// A six-sided die.
    ///
    /// Damage dealt by shortswords and Fireball, and Sorcerer and Wizard hit points; the die everyone already owns.
    public static let d6 = Die(uncheckedSides: 6)

    /// An eight-sided die.
    ///
    /// Damage dealt by longswords, and hit points of Clerics, Rogues and most other classes; the dependable one.
    public static let d8 = Die(uncheckedSides: 8)

    /// A ten-sided die.
    ///
    /// Damage dealt by a longsword in two hands, and Fighter, Paladin and Ranger hit points; rolled in pairs when
    /// the d100 has gone missing.
    public static let d10 = Die(uncheckedSides: 10)

    /// A twelve-sided die.
    ///
    /// Damage dealt by heavy weapons, and Barbarian hit points; probably not a coincidence.
    public static let d12 = Die(uncheckedSides: 12)

    /// A twenty-sided die.
    ///
    /// Decides attacks, saving throws and ability checks, and so the fate of most characters; blame it accordingly.
    public static let d20 = Die(uncheckedSides: 20)

    /// A hundred-sided die.
    ///
    /// Rolled on tables for treasure, trinkets and Wild Magic surges; usually as two d10s, since the real thing
    /// never stops rolling.
    public static let d100 = Die(uncheckedSides: 100)
}

extension Die: CaseIterable {
    /// Standard dice, smallest first.
    public static let allCases: [Die] = [.d1, .d2, .d3, .d4, .d6, .d8, .d10, .d12, .d20, .d100]
}

extension Die: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.sides < rhs.sides
    }
}

extension Die: CustomStringConvertible {
    public var description: String {
        "d\(sides)"
    }
}

extension Die: Rollable {
    /// The average roll from this die.
    public var average: Int {
        (sides + 1) / 2
    }

    /// The range of possible rolls from this die.
    public var range: ClosedRange<Int> {
        1...sides
    }

    public func roll(using generator: inout some RandomNumberGenerator) -> Int {
        .random(in: range, using: &generator)
    }
}

/// One or more ``Die`` to be rolled, or a modifier to be applied.
///
/// Each ``Die`` to be rolled, along with the count of that die, is given in the associated values of ``die(_:count:)``.
///
/// Modifiers to be added to, or subtracted from, the roll are given in the associated value of ``modifier(_:)``.
public enum Dice: Equatable, Hashable, Sendable {
    case die(Die, count: Int = 1)
    case modifier(Int)
}

extension Dice: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        if lhs.range.upperBound != rhs.range.upperBound {
            lhs.range.upperBound < rhs.range.upperBound
        } else {
            switch (lhs, rhs) {
            case let (.die(lhsDie, lhsCount), .die(rhsDie, rhsCount)):
                if lhsDie != rhsDie { lhsDie < rhsDie } else { lhsCount < rhsCount }
            case (.die, .modifier): true
            default: false
            }
        }
    }
}

extension Dice: CustomStringConvertible {
    public var description: String {
        switch self {
        case let .die(die, count):
            count.formatted(.number) + String(describing: die)
        case let .modifier(modifier):
            modifier.formatted(.number)
        }
    }
}

extension Dice: Rollable {
    /// The average roll from the dice or value of the modifier.
    public var average: Int {
        Int(mean.rounded(.towardZero))
    }

    /// The average roll from the dice or value of the modifier, before rounding.
    fileprivate var mean: Double {
        switch self {
        case let .die(die, count): Double(count * (die.sides + 1)) / 2
        case let .modifier(modifier): Double(modifier)
        }
    }

    /// The range of possible rolls from the dice or value of the modifier.
    public var range: ClosedRange<Int> {
        switch self {
        case let .die(die, count) where count < 0:
            (die.range.upperBound * count)...(die.range.lowerBound * count)
        case let .die(die, count):
            (die.range.lowerBound * count)...(die.range.upperBound * count)
        case let .modifier(modifier):
            modifier...modifier
        }
    }

    public func roll(using generator: inout some RandomNumberGenerator) -> Int {
        switch self {
        case let .die(die, count):
            let total = (0..<abs(count)).reduce(0) { total, _ in total + die.roll(using: &generator) }
            return count < 0 ? -total : total
        case let .modifier(modifier):
            return modifier
        }
    }
}

/// Dice notation.
///
/// Encodes the notation of ``Dice`` to be rolled, with modifiers added or subtracted, e.g. `"2d6 + 4"`.
public struct DiceNotation: Equatable, Hashable, Sendable {
    /// Dice to be rolled and modifiers to be added to or subtracted from the rolled total.
    public let dice: [Dice]

    /// Initialize dice.
    public init(_ dice: [Dice]) {
        self.dice = dice
    }

    /// Initialize a simple dice notation.
    /// - Parameters:
    ///   - die: Die to be rolled.
    ///   - count: Number of `die` to be rolled.
    ///   - modifier: Modifier to be added to or subtracted from the rolled total.
    public init(_ die: Die, count: Int = 1, modifier: Int = 0) {
        dice = [.die(die, count: count)]
            + (modifier != 0 ? [.modifier(modifier)] : [])
    }
}

extension DiceNotation: ExpressibleByArrayLiteral, ExpressibleByStringLiteral {
    /// Initialize ``dice`` from an array literal.
    public init(arrayLiteral elements: Dice...) {
        self.init(elements)
    }

    /// Initialize from a string literal by parsing as a string.
    public init(stringLiteral value: String) {
        guard let diceNotation = Self(string: value) else {
            fatalError("String literal must be a dice notation")
        }
        self = diceNotation
    }
}

extension DiceNotation: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.dice.lexicographicallyPrecedes(rhs.dice)
    }
}

extension DiceNotation {
    /// Initialize a new dice notation from the given string.
    /// - Parameter string: The string representation of the dice notation.
    /// - Returns: `nil` if the string does not match the format of a dice notation.
    public init?(string: String) {
        let signReference = RegexBuilder.Reference.synchronized(Int.self)
        let signRegex = Regex {
            ZeroOrMore(.whitespace)
            Capture(as: signReference) {
                One(CharacterClass.anyOf("+\u{2012}\u{2212}-"))
            } transform: { match in
                match == "+" ? 1 : -1
            }
            ZeroOrMore(.whitespace)
        }

        let diceCountReference = RegexBuilder.Reference.synchronized(Int.self)
        let dieReference = RegexBuilder.Reference.synchronized(Die.self)
        let diceRegex = Regex {
            TryCapture(as: diceCountReference) {
                ZeroOrMore(.digit)
            } transform: { match in
                match.isEmpty ? 1 : Int(match)
            }
            "d"
            TryCapture(as: dieReference) {
                OneOrMore(.digit)
            } transform: { match in
                Int(match).flatMap { Die(sides: $0) }
            }
        }

        let modifierReference = RegexBuilder.Reference.synchronized(Int.self)
        let modifierRegex = Regex {
            TryCapture(as: modifierReference) {
                OneOrMore(.digit)
            } transform: { match in
                Int(match)
            }
        }

        var dice: [Dice] = []

        var remainingString = string[...]
        while !remainingString.isEmpty {
            let sign: Int
            if let match = remainingString.prefixMatch(of: signRegex) {
                sign = match[signReference]
                remainingString = remainingString[match.range.upperBound...]
            } else if dice.isEmpty {
                sign = 1
            } else {
                return nil
            }

            if let match = remainingString.prefixMatch(of: diceRegex) {
                dice.append(.die(match[dieReference], count: sign * match[diceCountReference]))
                remainingString = remainingString[match.range.upperBound...]
            } else if let match = remainingString.prefixMatch(of: modifierRegex) {
                dice.append(.modifier(sign * match[modifierReference]))
                remainingString = remainingString[match.range.upperBound...]
            } else {
                return nil
            }
        }

        self.init(dice)
    }

    /// Returns the string representation of the dice notation.
    var string: String {
        dice.reduce("") { partialResult, dice in
            switch dice {
            case let .die(die, count):
                if partialResult.isEmpty {
                    "\(count)d\(die.sides)"
                } else {
                    "\(partialResult) \(count < 0 ? "-" : "+") \(abs(count))d\(die.sides)"
                }
            case let .modifier(modifier):
                if partialResult.isEmpty {
                    "\(modifier)"
                } else {
                    "\(partialResult) \(modifier < 0 ? "-" : "+") \(abs(modifier))"
                }
            }
        }
    }
}

extension DiceNotation: CustomStringConvertible {
    public var description: String {
        dice.reduce("") { partialResult, dice in
            switch dice {
            case let .die(die, count):
                if partialResult.isEmpty {
                    String(describing: dice)
                } else if count < 0 {
                    "\(partialResult) - \(abs(count))\(die)"
                } else {
                    "\(partialResult) + \(count)\(die)"
                }
            case let .modifier(modifier):
                if partialResult.isEmpty {
                    String(describing: dice)
                } else if modifier < 0 {
                    "\(partialResult) - \(abs(modifier))"
                } else {
                    "\(partialResult) + \(modifier)"
                }
            }
        }
    }
}

extension DiceNotation: Rollable {
    public var average: Int {
        let (dice, modifiers) = self.dice.reduce((0.0, 0)) { partialResult, dice in
            switch dice {
            case .die: (partialResult.0 + dice.mean, partialResult.1)
            case let .modifier(modifier): (partialResult.0, partialResult.1 + modifier)
            }
        }
        return Int(dice.rounded(.towardZero)) + modifiers
    }

    public var range: ClosedRange<Int> {
        dice.reduce(0...0) { partialResult, dice in
            (partialResult.lowerBound + dice.range.lowerBound)...(partialResult.upperBound + dice.range.upperBound)
        }
    }

    public func roll(using generator: inout some RandomNumberGenerator) -> Int {
        dice.reduce(0) { $0 + $1.roll(using: &generator) }
    }
}
