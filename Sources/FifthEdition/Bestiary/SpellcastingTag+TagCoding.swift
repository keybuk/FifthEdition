//
//  SpellcastingTag+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension SpellcastingTag: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(SpellcastingTag, String)] = [
        (.psionics, "P"),
        (.innate, "I"),
        (.formOnly, "F"),
        (.shared, "S"),
        (.other, "O"),
        (.artificer, "CA"),
        (.bard, "CB"),
        (.cleric, "CC"),
        (.druid, "CD"),
        (.paladin, "CP"),
        (.ranger, "CR"),
        (.sorcerer, "CS"),
        (.warlock, "CL"),
        (.wizard, "CW"),
    ]
}
