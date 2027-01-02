//
//  Table+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

extension Table: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case page
        // TODO: data, _copy.
        case type
        case tables
        case isLegacy = "legacy"
        case otherSources
        case referenceSources
        case reprintedAs
        case chapter
        case parent = "parentEntity"
        case srd
        case srd52
        case basicRules
        case basicRules2024

        // Coded by Entry.Table.
        case caption
        case isStriped
        case isNameGenerator
        case style
        case colLabels
        case colLabelRows
        case colStyles
        case rowLabels
        case rowStyles
        case rows
        case footnotes

        /// Added by FifthEdition, and not part of the schema.
        case edition = "_edition"
    }

    /// Values of the `type` key of a table.
    enum TypeCodingValues: String, Codable {
        /// Table.
        case table

        /// Group of tables.
        case tableGroup
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        isLegacy = try container.decodeIfPresent(Bool.self, forKey: .isLegacy) ?? false
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        chapter = try container.decodeIfPresent(Chapter.self, forKey: .chapter)
        parent = try container.decodeIfPresent(Parent.self, forKey: .parent)
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)

        // The type is optional, and a table when omitted.
        switch try container.decodeIfPresent(TypeCodingValues.self, forKey: .type) ?? .table {
        case .table:
            // The table shares this object, so the publication properties are removed from it.
            var table = try Entry.Table(from: decoder)
            table.name = nil
            table.source = nil
            table.page = nil
            table.inSrd = nil
            table.inSrd52 = nil
            table.inBasicRules = nil
            table.inBasicRules2024 = nil
            content = .table(table)
        case .tableGroup:
            content = try .tableGroup(container.decode([Entry.Table].self, forKey: .tables))
        }
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        // The table shares this object, and is encoded first so the publication properties replace its own.
        if case let .table(table) = content {
            try table.encode(to: encoder)
        }

        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(isLegacy ? true : nil, forKey: .isLegacy)
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encodeIfPresent(chapter, forKey: .chapter)
        try container.encodeIfPresent(parent, forKey: .parent)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)

        if case let .tableGroup(tables) = content {
            try container.encode(TypeCodingValues.tableGroup, forKey: .type)
            try container.encode(tables.map(Entry.table), forKey: .tables)
        }
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
