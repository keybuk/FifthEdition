//
//  ItemMastery.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import RawRepresentableOptions

/// Mastery property of a weapon, for characters that have mastered it.
@RawRepresentableOptions
public struct ItemMastery: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Hits a second creature nearby.
    @Option("Cleave") public static var cleave: Self

    /// Hurts even when it misses.
    @Option("Graze") public static var graze: Self

    /// Makes the extra attack of a light weapon part of the same action.
    @Option("Nick") public static var nick: Self

    /// Pushes what it hits away.
    @Option("Push") public static var push: Self

    /// Makes what it hits worse at attacking.
    @Option("Sap") public static var sap: Self

    /// Slows what it hits.
    @Option("Slow") public static var slow: Self

    /// Knocks what it hits over.
    @Option("Topple") public static var topple: Self

    /// Makes what it hits easier to hit again.
    @Option("Vex") public static var vex: Self
}

extension ItemMastery: Comparable {
    /// Masteries are ordered by name, as in the books' lists of them.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
