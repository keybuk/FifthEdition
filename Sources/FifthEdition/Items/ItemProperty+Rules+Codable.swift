//
//  ItemProperty+Rules+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension ItemProperty.Rules: Codable {
    enum CodingKeys: String, CodingKey {
        case property = "abbreviation"
        case source
        case page
        case srd
        case srd52
        case basicRules
        case basicRules2024
        case reprintedAs
        case template
        case entries
        case entriesTemplate
        case name

        /// Added by FifthEdition, and not part of the schema.
        case edition = "_edition"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        property = try container.decode(ItemProperty.self, forKey: .property, configuration: .tag)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        template = try container.decodeIfPresent(String.self, forKey: .template)
        entries = try container.decodeItemRulesEntriesIfPresent(
            forKey: .entries,
            orTemplateForKey: .entriesTemplate,
        )
        name = try container.decodeIfPresent(String.self, forKey: .name) ?? Self.defaultName(
            property: property,
            entries: entries,
        )
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(property, forKey: .property, configuration: .tag)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encodeIfPresent(template, forKey: .template)
        try container.encodeItemRulesEntriesIfPresent(
            entries,
            forKey: .entries,
            orTemplateForKey: .entriesTemplate,
        )
        try container.encodeIfPresent(
            name != Self.defaultName(property: property, entries: entries) ? name : nil,
            forKey: .name,
        )
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}

private extension ItemProperty.Rules {
    /// Name of the property when the rules don't give one.
    /// - Parameters:
    ///   - property: Property that the rules are for.
    ///   - entries: Rules text.
    /// - Returns: The heading of the text, or the usual name of the property when it has none.
    static func defaultName(property: ItemProperty, entries: [Entry]) -> String {
        // The name of plain text is all of it, which isn't a heading.
        if let entry = entries.first, !entry.isText, !entry.name.isEmpty {
            entry.name
        } else {
            property.rawValue
        }
    }
}
