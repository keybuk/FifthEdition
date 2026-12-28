//
//  ItemProperty+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension ItemProperty: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(ItemProperty, String)] = [
        (.ammunition, "A"),
        (.burstFire, "BF"),
        (.evolvingItem, "Evo"),
        (.finesse, "F"),
        (.firearmAmmunition, "AF"),
        (.heavy, "H"),
        (.light, "L"),
        (.loading, "LD"),
        (.reach, "R"),
        (.reload, "RLD"),
        (.thrown, "T"),
        (.twoHanded, "2H"),
        (.versatile, "V"),
        (.vestige, "Vst"),
        (.special, "S"),
    ]
}

public extension ItemProperty {
    init(from decoder: any Decoder, configuration _: TagCodingConfiguration) throws {
        let container = try decoder.singleValueContainer()
        let tag = try container.decode(String.self)

        // Homebrew has properties of its own, which are known only by their tag.
        self = Self.value(for: tag) ?? Self(rawValue: tag)
    }

    func encode(to encoder: any Encoder, configuration _: TagCodingConfiguration) throws {
        var container = encoder.singleValueContainer()
        try container.encode(Self.tag(for: self) ?? rawValue)
    }
}
