//
//  Recipe+Diet+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension Recipe.Diet: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(Recipe.Diet, String)] = [
        (.omnivorous, "X"),
        (.vegan, "V"),
        (.vegetarian, "C"),
    ]
}
