//
//  ObjectType+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension ObjectType: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(ObjectType, String)] = [
        (.generic, "GEN"),
        (.siegeWeapon, "SW"),
        (.unknown, "U"),
    ]
}
