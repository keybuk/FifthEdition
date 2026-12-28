//
//  Psionic+PsionicType+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension Psionic.PsionicType: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(Psionic.PsionicType, String)] = [
        (.discipline, "D"),
        (.talent, "T"),
    ]
}

public extension Psionic.PsionicType {
    init(from decoder: any Decoder, configuration _: TagCodingConfiguration) throws {
        let container = try decoder.singleValueContainer()
        self = try Self(tag: container.decode(String.self))
    }

    func encode(to encoder: any Encoder, configuration _: TagCodingConfiguration) throws {
        var container = encoder.singleValueContainer()
        try container.encode(tag)
    }
}

extension Psionic.PsionicType {
    /// Initialize from the tag of a type.
    ///
    /// Homebrew has types of its own, which are known only by their tag.
    /// - Parameter tag: Tag from the data.
    init(tag: String) {
        self = Self.value(for: tag) ?? Self(rawValue: tag)
    }

    /// Tag of the type.
    var tag: String {
        Self.tag(for: self) ?? rawValue
    }
}
