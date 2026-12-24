//
//  Item+Tier.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension Item {
    /// Tier of a magic item.
    ///
    /// Tiers are ordered from the least to the most.
    enum Tier: String, CaseIterable, Codable, Sendable {
        /// Item that matters little in a fight.
        case minor

        /// Item that makes a character more powerful.
        case major
    }
}

extension Item.Tier: Comparable {
    /// Compares by the order of the cases.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}
