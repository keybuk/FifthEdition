//
//  Damage+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension Damage: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(Damage, String)] = [
        (.acid, "A"),
        (.bludgeoning, "B"),
        (.cold, "C"),
        (.fire, "F"),
        (.force, "O"),
        (.lightning, "L"),
        (.necrotic, "N"),
        (.piercing, "P"),
        (.poison, "I"),
        (.psychic, "Y"),
        (.radiant, "R"),
        (.slashing, "S"),
        (.thunder, "T"),
    ]
}
