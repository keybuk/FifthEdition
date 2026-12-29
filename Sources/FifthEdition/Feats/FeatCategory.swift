//
//  FeatCategory.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import RawRepresentableOptions

/// Category of feats.
///
/// A feat belongs to one category, and is chosen when something gives a character a feat of that category, such as a
/// background giving an Origin feat.
@RawRepresentableOptions
public struct FeatCategory: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Feats that come with a price, given by something sinister.
    @Option("dark gift") public static var darkGift: Self

    /// Feats of those who carry a dragonmark.
    public static var dragonmark: Self

    /// Feats for characters of level 19 or higher.
    @Option("epic boon") public static var epicBoon: Self

    /// Feats for characters trained to fight.
    @Option("fighting style") public static var fightingStyle: Self

    /// Feats that replace a paladin's fighting style.
    @Option("fighting style replacement (paladin)") public static var paladinFightingStyle: Self

    /// Feats that replace a ranger's fighting style.
    @Option("fighting style replacement (ranger)") public static var rangerFightingStyle: Self

    /// Feats that have no other category.
    public static var general: Self

    /// Feats given by a character's background.
    public static var origin: Self
}

extension FeatCategory: Comparable {
    /// Categories have no order of their own, so are ordered by name.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
