//
//  SpellAttack+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension SpellAttack: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(SpellAttack, String)] = [
        (.melee, "M"),
        (.ranged, "R"),
        (.other, "O"),
    ]
}
