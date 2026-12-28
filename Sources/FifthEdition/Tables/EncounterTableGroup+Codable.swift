//
//  EncounterTableGroup+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension EncounterTableGroup: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case tables
        case page
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        tables = try container.decode([EncounterTable].self, forKey: .tables)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encode(tables, forKey: .tables)
        try container.encodeIfPresent(page, forKey: .page)
    }
}
