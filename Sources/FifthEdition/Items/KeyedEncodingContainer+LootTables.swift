//
//  KeyedEncodingContainer+LootTables.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

extension KeyedEncodingContainer {
    /// Encodes the tables of treasure that items with magic are in, when there are any.
    /// - Parameters:
    ///   - lootTables: Tables that each item is in, by the identifiers of the items.
    ///   - key: Key of the tables.
    /// - Throws: `EncodingError` when the tables can't be encoded.
    mutating func encodeLootTables(_ lootTables: [UID: Set<UID>], forKey key: Key) throws {
        let tables = lootTables.reduce(into: [String: [String: [String]]]()) { tables, element in
            tables[element.key.source, default: [:]][element.key.name] = element.value.map { table in
                table.source == "DMG" ? table.name : table.string
            }.sorted()
        }
        try encodeIfPresent(!tables.isEmpty ? tables : nil, forKey: key)
    }
}
