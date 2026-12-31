//
//  Language+Rules+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

extension Language.Rules: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case entries
        case source
        case page
        case isLegacy = "legacy"
        case otherSources
        case referenceSources
        case reprintedAs
        case typicalSpeakers
        case origin
        case script
        case type
        case additionalSources
        case dialects
        case fonts
        case hasFluff
        case hasFluffImages
        case srd
        case srd52
        case basicRules
        case basicRules2024
        // TODO: _copy.

        /// Added by FifthEdition, and not part of the schema.
        case edition = "_edition"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        isLegacy = try container.decodeIfPresent(Bool.self, forKey: .isLegacy) ?? false
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        typicalSpeakers = try container.decodeIfPresent([String].self, forKey: .typicalSpeakers) ?? []
        origin = try container.decodeIfPresent(String.self, forKey: .origin)
        script = try container.decodeIfPresent(Script.self, forKey: .script)
        type = try container.decodeIfPresent(Language.LanguageType.self, forKey: .type)
        additionalSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .additionalSources) ?? []
        dialects = try container.decodeIfPresent(Set<String>.self, forKey: .dialects) ?? []
        fonts = try container.decodeIfPresent([String].self, forKey: .fonts) ?? []
        hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
        hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages) ?? false
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(isLegacy ? true : nil, forKey: .isLegacy)
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encodeIfPresent(!typicalSpeakers.isEmpty ? typicalSpeakers : nil, forKey: .typicalSpeakers)
        try container.encodeIfPresent(origin, forKey: .origin)
        try container.encodeIfPresent(script, forKey: .script)
        try container.encodeIfPresent(type, forKey: .type)
        try container.encodeIfPresent(!additionalSources.isEmpty ? additionalSources : nil, forKey: .additionalSources)
        try container.encodeIfPresent(!dialects.isEmpty ? dialects : nil, forKey: .dialects)
        try container.encodeIfPresent(!fonts.isEmpty ? fonts : nil, forKey: .fonts)
        try container.encodeIfPresent(hasFluff ? true : nil, forKey: .hasFluff)
        try container.encodeIfPresent(hasFluffImages ? true : nil, forKey: .hasFluffImages)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
