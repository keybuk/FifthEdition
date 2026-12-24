//
//  FeatCategory.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Category of feats.
///
/// A feat belongs to one category, and is chosen when something gives a character a feat of that category, such as a
/// background giving an Origin feat.
public enum FeatCategory: String, CaseIterable, Codable, Sendable {
    /// Feats that come with a price, given by something sinister.
    case darkGift = "dark gift"

    /// Feats of those who carry a dragonmark.
    case dragonmark

    /// Feats for characters of level 19 or higher.
    case epicBoon = "epic boon"

    /// Feats for characters trained to fight.
    case fightingStyle = "fighting style"

    /// Feats that replace a paladin's fighting style.
    case paladinFightingStyle = "fighting style replacement (paladin)"

    /// Feats that replace a ranger's fighting style.
    case rangerFightingStyle = "fighting style replacement (ranger)"

    /// Feats that have no other category.
    case general

    /// Feats given by a character's background.
    case origin
}

extension FeatCategory: Comparable {
    /// Categories have no order of their own, so are ordered by name.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
