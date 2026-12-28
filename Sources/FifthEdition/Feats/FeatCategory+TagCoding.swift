//
//  FeatCategory+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension FeatCategory: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(FeatCategory, String)] = [
        (.darkGift, "DG"),
        (.dragonmark, "D"),
        (.epicBoon, "EB"),
        (.fightingStyle, "FS"),
        (.paladinFightingStyle, "FS:P"),
        (.rangerFightingStyle, "FS:R"),
        (.general, "G"),
        (.origin, "O"),
    ]
}
