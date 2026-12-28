//
//  HazardType+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension HazardType: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(HazardType, String)] = [
        (.eldritchStorm, "EST"),
        (.environmental, "ENV"),
        (.general, "HAZ"),
        (.generic, "GEN"),
        (.weather, "WTH"),
        (.wilderness, "WLD"),
    ]
}
