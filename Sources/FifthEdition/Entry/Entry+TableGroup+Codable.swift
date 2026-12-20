//
//  Entry+TableGroup+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.TableGroup: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        tables = try container.decode([Entry.Table].self, forKey: .tables)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(tables.map(Entry.table), forKey: .tables)
        try encodeCommonProperties(to: &container)
    }
}
