//
//  Die.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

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

    /// Initialize a die without checking the number of sides, for the static dice.
    /// - Parameter sides: Number of sides, which must be at least one.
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

    /// Returns a random roll using the given generator as a source for randomness.
    /// - Parameter generator: The random number generator to use when creating the roll.
    /// - Returns: A random value within ``range``.
    public func roll(using generator: inout some RandomNumberGenerator) -> Int {
        .random(in: range, using: &generator)
    }
}
