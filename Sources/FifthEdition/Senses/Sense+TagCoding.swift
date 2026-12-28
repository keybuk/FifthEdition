//
//  Sense+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension Sense: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(Sense, String)] = [
        (.blindsight, "B"),
        (.darkvision, "D"),
        (.superiorDarkvision, "SD"),
        (.tremorsense, "T"),
        (.truesight, "U"),
    ]
}
