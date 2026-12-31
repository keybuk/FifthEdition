//
//  Card+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension Card: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case alias
        case source
        case otherSources
        case referenceSources
        case reprintedAs
        case set
        case page
        case srd
        case srd52
        case basicRules
        case basicRules2024
        case entries
        case face
        case back
        case suit
        case value
        case valueName
        case copy = "_copy"

        /// Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
        case edition = "_edition"
    }

    public init(from decoder: any Decoder) throws {
        try self.init(from: decoder, startingFrom: nil)
    }

    /// Decodes what a card writes for itself.
    /// - Parameters:
    ///   - decoder: Decoder for the card.
    ///   - parent: Card that a copy starts from, or `nil` when the card is not a copy. The copy takes the set, which
    ///     every card must have, and the number of a value that it only names, from it.
    /// - Throws: `DecodingError` when the data is not valid.
    init(from decoder: any Decoder, startingFrom parent: Self?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        alias = try container.decodeIfPresent(Set<String>.self, forKey: .alias) ?? []
        source = try container.decode(String.self, forKey: .source)
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        set = try container.decodeIfPresent(String.self, forKey: .set)
            ?? parent?.set
            ?? container.decode(String.self, forKey: .set)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        face = try container.decodeImageIfPresent(forKey: .face)
        back = try container.decodeImageIfPresent(forKey: .back)
        suit = try container.decodeIfPresent(Suit.self, forKey: .suit)

        // {"value": 1, "valueName": "Ace"}
        let valueName = try container.decodeIfPresent(String.self, forKey: .valueName)
        if let number = try container.decodeIfPresent(Int.self, forKey: .value) {
            value = Value(number, name: valueName)
        } else if let valueName, let number = parent?.value?.number {
            value = Value(number, name: valueName)
        } else if valueName != nil {
            throw DecodingError.dataCorruptedError(
                forKey: .valueName,
                in: container,
                debugDescription: "Name of a value without its number",
            )
        }
        copyOf = try container.decodeIfPresent(Identifier.self, forKey: .copyOf)
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(!alias.isEmpty ? alias : nil, forKey: .alias)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encode(set, forKey: .set)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encodeImageIfPresent(face, forKey: .face)
        try container.encodeImageIfPresent(back, forKey: .back)
        try container.encodeIfPresent(suit, forKey: .suit)
        try container.encodeIfPresent(value?.number, forKey: .value)
        try container.encodeIfPresent(value?.name, forKey: .valueName)
        try container.encodeIfPresent(copyOf, forKey: .copyOf)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
