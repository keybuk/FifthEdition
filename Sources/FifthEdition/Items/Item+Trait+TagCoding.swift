//
//  Item+Trait+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension Item.Trait: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(Item.Trait, String)] = [
        (.consumable, "CNS"),
        (.drink, "DRK"),
        (.food, "FOD"),
        (.makesFoodOrWater, "CF/W"),
        (.trinket, "TT"),
    ]
}
