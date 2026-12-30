//
//  ResourcePool.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import MemberwiseInit

/// Points or dice that a feature of homebrew gives a character to spend.
///
/// For example, a pool of six-sided dice, one more than the character's level, which returns after a short rest:
/// ```swift
/// let resource = ResourcePool(
///     "Grit Dice",
///     type: .dice(number: .fixed(1), faces: .fixed(6)),
///     count: .formula("1 + <$level$>"),
///     recharge: .shortRest,
/// )
/// ```
///
/// What a feature costs to use is a ``ResourceCost``.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct ResourcePool: Equatable, Hashable, Sendable {
    /// Name of the resource.
    @Init(label: "_")
    public var name: String

    /// What the pool holds.
    public var type: PoolType

    /// Number of points or dice in the pool when it is full.
    public var count: Amount

    /// When the pool is refilled, or `nil` when it isn't given.
    public var recharge: Item.Recharge?
}

public extension ResourcePool {
    /// Amount that may depend on the character.
    enum Amount: Equatable, Hashable, Sendable {
        /// Same amount for every character.
        case fixed(Int)

        /// Formula for the amount, such as `5 * <$level$>`.
        case formula(String)
    }
}

public extension ResourcePool {
    /// What a pool holds.
    enum PoolType: Equatable, Hashable, Sendable {
        /// Dice, each roll being of a number of them with a number of faces.
        case dice(number: Amount, faces: Amount)

        /// Points.
        case points
    }
}
