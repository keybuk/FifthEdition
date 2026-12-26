//
//  Deity+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

extension Deity: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case alias
        case reprintAlias
        case alignment
        case title
        case pantheon
        case category
        case domains
        case province
        case symbol
        case dogma
        case favoredWeapons
        case plane
        case worshipers
        case customProperties
        // TODO: brew foundryImg.
        // TODO: brew foundryAdvice.
        case source
        case entries
        case page
        case additionalSources
        case alternateNames = "altNames"
        case symbolImage = "symbolImg"
        case srd
        case srd52
        case basicRules
        case basicRules2024
        case isLegacy = "legacy"
        case extensionOf = "customExtensionOf"
        case hasPiety = "piety"
        case copy = "_copy"
    }

    public init(from decoder: any Decoder) throws {
        try self.init(from: decoder, startingFrom: nil)
    }

    /// Decodes what a deity writes for itself.
    /// - Parameters:
    ///   - decoder: Decoder for the deity.
    ///   - parent: Deity that a copy starts from, or `nil` when the deity is not a copy. The copy takes the pantheon,
    ///     which every deity must have, from it.
    /// - Throws: `DecodingError` when the data is not valid.
    init(from decoder: any Decoder, startingFrom parent: Self?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        alias = try container.decodeIfPresent(Set<String>.self, forKey: .alias) ?? []
        reprintAlias = try container.decodeIfPresent(String.self, forKey: .reprintAlias)
        alignment = try container.decodeIfPresent(Creature.Alignments.self, forKey: .alignment)
        title = try container.decodeIfPresent(String.self, forKey: .title)
        pantheon = try container.decodeIfPresent(Pantheon.self, forKey: .pantheon)
            ?? parent?.pantheon
            ?? container.decode(Pantheon.self, forKey: .pantheon)
        category = try container.decodeIfPresent(String.self, forKey: .category)
        domains = try container.decodeIfPresent(Set<Domain>.self, forKey: .domains) ?? []
        province = try container.decodeIfPresent(String.self, forKey: .province)
        symbol = try container.decodeIfPresent(String.self, forKey: .symbol)
        dogma = try container.decodeIfPresent(String.self, forKey: .dogma)
        favoredWeapons = try container.decodeIfPresent(String.self, forKey: .favoredWeapons)
        plane = try container.decodeIfPresent(String.self, forKey: .plane)
        worshipers = try container.decodeIfPresent(String.self, forKey: .worshipers)
        customProperties = try container.decodeIfPresent(
            [String: CustomProperty].self,
            forKey: .customProperties,
        ) ?? [:]
        source = try container.decode(String.self, forKey: .source)
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        additionalSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .additionalSources) ?? []
        alternateNames = try container.decodeIfPresent([String].self, forKey: .alternateNames) ?? []

        // The picture is written as an entry: {"type": "image", "href": {...}}
        if let entry = try container.decodeIfPresent(Entry.self, forKey: .symbolImage) {
            guard case let .image(image) = entry else {
                throw DecodingError.dataCorruptedError(
                    forKey: .symbolImage,
                    in: container,
                    debugDescription: "Symbol is not an image",
                )
            }
            symbolImage = image
        }

        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        isLegacy = try container.decodeIfPresent(Bool.self, forKey: .isLegacy) ?? false

        // "Bahgtru|Orc|SCAG"
        if let string = try container.decodeIfPresent(String.self, forKey: .extensionOf) {
            guard let identifier = Identifier(string: string) else {
                throw DecodingError.dataCorruptedError(
                    forKey: .extensionOf,
                    in: container,
                    debugDescription: "Invalid identifier of a deity: \(string)",
                )
            }
            extensionOf = identifier
        }

        hasPiety = try container.decodeIfPresent(Bool.self, forKey: .hasPiety) ?? false
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(!alias.isEmpty ? alias : nil, forKey: .alias)
        try container.encodeIfPresent(reprintAlias, forKey: .reprintAlias)
        try container.encodeIfPresent(alignment, forKey: .alignment)
        try container.encodeIfPresent(title, forKey: .title)
        try container.encode(pantheon, forKey: .pantheon)
        try container.encodeIfPresent(category, forKey: .category)
        try container.encodeIfPresent(!domains.isEmpty ? domains.sorted() : nil, forKey: .domains)
        try container.encodeIfPresent(province, forKey: .province)
        try container.encodeIfPresent(symbol, forKey: .symbol)
        try container.encodeIfPresent(dogma, forKey: .dogma)
        try container.encodeIfPresent(favoredWeapons, forKey: .favoredWeapons)
        try container.encodeIfPresent(plane, forKey: .plane)
        try container.encodeIfPresent(worshipers, forKey: .worshipers)
        try container.encodeIfPresent(!customProperties.isEmpty ? customProperties : nil, forKey: .customProperties)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(!additionalSources.isEmpty ? additionalSources : nil, forKey: .additionalSources)
        try container.encodeIfPresent(!alternateNames.isEmpty ? alternateNames : nil, forKey: .alternateNames)
        if let symbolImage {
            try container.encode(Entry.image(symbolImage), forKey: .symbolImage)
        }
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
        try container.encodeIfPresent(isLegacy ? true : nil, forKey: .isLegacy)
        try container.encodeIfPresent(extensionOf?.string, forKey: .extensionOf)
        try container.encodeIfPresent(hasPiety ? true : nil, forKey: .hasPiety)
    }
}
