//
//  Deck+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension Deck: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case alias
        case source
        case otherSources
        case referenceSources
        case reprintedAs
        case page
        case srd
        case srd52
        case basicRules
        case basicRules2024
        case cards
        case entries
        case spreads
        case back
        case hasCardArt
        case copy = "_copy"

        /// Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
        case edition = "_edition"
    }

    public init(from decoder: any Decoder) throws {
        try self.init(from: decoder, startingFrom: nil)
    }

    /// Decodes what a deck writes for itself.
    /// - Parameters:
    ///   - decoder: Decoder for the deck.
    ///   - parent: Deck that a copy starts from, or `nil` when the deck is not a copy. The copy takes the cards, which
    ///     every deck must have, from it.
    /// - Throws: `DecodingError` when the data is not valid.
    init(from decoder: any Decoder, startingFrom parent: Self?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        alias = try container.decodeIfPresent(Set<String>.self, forKey: .alias) ?? []
        source = try container.decode(String.self, forKey: .source)
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        cards = try container.decodeIfPresent([CardReference].self, forKey: .cards)
            ?? parent?.cards
            ?? container.decode([CardReference].self, forKey: .cards)
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        spreads = try container.decodeIfPresent([Spread].self, forKey: .spreads) ?? []
        back = try container.decodeImageIfPresent(forKey: .back)
        hasCardArt = try container.decodeIfPresent(Bool.self, forKey: .hasCardArt) ?? false
        copyOf = try container.decodeIfPresent(UID.self, forKey: .copyOf)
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
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
        try container.encode(cards, forKey: .cards)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encodeIfPresent(!spreads.isEmpty ? spreads : nil, forKey: .spreads)
        try container.encodeImageIfPresent(back, forKey: .back)
        try container.encodeIfPresent(hasCardArt ? true : nil, forKey: .hasCardArt)
        try container.encodeIfPresent(copyOf, forKey: .copyOf, configuration: .object)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
