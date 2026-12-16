//
//  Rollable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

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
    /// Returns a random roll.
    /// - Returns: A random value within ``range``.
    func roll() -> Int {
        var generator = SystemRandomNumberGenerator()
        return roll(using: &generator)
    }
}
