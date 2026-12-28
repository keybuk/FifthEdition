//
//  SpellSchool+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension SpellSchool: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(SpellSchool, String)] = [
        (.abjuration, "A"),
        (.conjuration, "C"),
        (.divination, "D"),
        (.enchantment, "E"),
        (.evocation, "V"),
        (.illusion, "I"),
        (.necromancy, "N"),
        (.transmutation, "T"),
        (.psionic, "P"),
    ]
}

public extension SpellSchool {
    init(from decoder: any Decoder, configuration _: TagCodingConfiguration) throws {
        let container = try decoder.singleValueContainer()
        let tag = try container.decode(String.self)

        // Homebrew has schools of its own, which are known only by their tag.
        self = Self.value(for: tag) ?? Self(rawValue: tag)
    }

    func encode(to encoder: any Encoder, configuration _: TagCodingConfiguration) throws {
        var container = encoder.singleValueContainer()
        try container.encode(Self.tag(for: self) ?? rawValue)
    }
}
