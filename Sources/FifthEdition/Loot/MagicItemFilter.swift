//
//  MagicItemFilter.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Properties of the magic items that can be chosen from.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct MagicItemFilter: Codable, Equatable, Hashable, Sendable {
    /// Rarity of the items, or `nil` if they can be of any.
    public var rarity: Rarity?

    /// Tier of the items, or `nil` if they can be of either.
    public var tier: Item.Tier?
}
