//
//  ItemProperty+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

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
