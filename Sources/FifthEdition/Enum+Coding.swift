//
//  Enum+Coding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/25.
//

extension Damage: AlternativeCodingMap {
    static let codingValues: [(Damage, String)] = [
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
