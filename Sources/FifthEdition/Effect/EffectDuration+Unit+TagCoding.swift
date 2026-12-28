//
//  EffectDuration+Unit+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension EffectDuration.Unit: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(EffectDuration.Unit, String)] = [
        (.round, "rnd"),
        (.minute, "min"),
        (.hour, "hr"),
    ]
}

public extension EffectDuration.Unit {
    init(from decoder: any Decoder, configuration _: TagCodingConfiguration) throws {
        let container = try decoder.singleValueContainer()
        let tag = try container.decode(String.self)

        // A unit that has no tag, including one from homebrew, is written as its name.
        self = Self.value(for: tag) ?? Self(rawValue: tag)
    }

    func encode(to encoder: any Encoder, configuration _: TagCodingConfiguration) throws {
        var container = encoder.singleValueContainer()
        try container.encode(Self.tag(for: self) ?? rawValue)
    }
}
