//
//  ItemType+Rules+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension ItemType.Rules: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case type = "abbreviation"
        case source
        case page
        case srd
        case srd52
        case basicRules
        case basicRules2024
        case reprintedAs
        case copy = "_copy"
        case entries
        case entriesTemplate

        /// Added by FifthEdition, and not part of the schema.
        case edition = "_edition"
    }

    enum CopyCodingKeys: String, CodingKey {
        case type = "abbreviation"
        case source
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        type = try container.decode(ItemType.self, forKey: .type, configuration: .tag)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        if container.contains(.copy) {
            // {"abbreviation": "SHP", "source": "XPHB"}
            let copyContainer = try container.nestedContainer(keyedBy: CopyCodingKeys.self, forKey: .copy)
            copyOf = try Sourced(
                copyContainer.decode(ItemType.self, forKey: .type, configuration: .tag),
                source: copyContainer.decode(String.self, forKey: .source),
            )
        }
        entries = try container.decodeItemRulesEntriesIfPresent(
            forKey: .entries,
            orTemplateForKey: .entriesTemplate,
        )
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(type, forKey: .type, configuration: .tag)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        if let copyOf {
            var copyContainer = container.nestedContainer(keyedBy: CopyCodingKeys.self, forKey: .copy)
            try copyContainer.encode(copyOf.value, forKey: .type, configuration: .tag)
            try copyContainer.encode(copyOf.source, forKey: .source)
        }
        try container.encodeItemRulesEntriesIfPresent(
            entries,
            forKey: .entries,
            orTemplateForKey: .entriesTemplate,
        )
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
