//
//  MagicItemTable+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension MagicItemTable: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case page
        case type
        case rows = "table"

        /// Added by FifthEdition, and not part of the schema.
        case edition = "_edition"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        type = try container.decode(TableType.self, forKey: .type)
        rows = try container.decode([LootItem].self, forKey: .rows)
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encode(type, forKey: .type)
        try container.encode(rows, forKey: .rows)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
