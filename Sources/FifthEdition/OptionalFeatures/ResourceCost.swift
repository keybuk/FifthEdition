//
//  ResourceCost.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Amount of a resource that a character spends to use a feature.
///
/// For example, a Metamagic option that costs 2 Sorcery Points:
/// ```swift
/// let cost = ResourceCost("Sorcery Point", amount: 2...2)
/// ```
@MemberwiseInit(.public)
public struct ResourceCost: Equatable, Hashable, Sendable {
    /// Name of one of the resource, such as `Sorcery Point`.
    @Init(label: "_")
    public var name: String

    /// Amount that the character spends, which is a range when they choose how much.
    public var amount: ClosedRange<Int> = 1...1
}
