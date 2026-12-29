//
//  FeatCategory+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension FeatCategory: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(FeatCategory, String)] = [
        (.darkGift, "DG"),
        (.dragonmark, "D"),
        (.epicBoon, "EB"),
        (.fightingStyle, "FS"),
        (.paladinFightingStyle, "FS:P"),
        (.rangerFightingStyle, "FS:R"),
        (.general, "G"),
        (.origin, "O"),
    ]
}

public extension FeatCategory {
    init(from decoder: any Decoder, configuration _: TagCodingConfiguration) throws {
        let container = try decoder.singleValueContainer()
        let tag = try container.decode(String.self)

        // Homebrew has categories of its own, which are known only by their tag.
        self = Self.value(for: tag) ?? Self(rawValue: tag)
    }

    func encode(to encoder: any Encoder, configuration _: TagCodingConfiguration) throws {
        var container = encoder.singleValueContainer()
        try container.encode(Self.tag(for: self) ?? rawValue)
    }
}
