//
//  KeyedDecodingContainer+LootTables.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

extension KeyedDecodingContainer {
    /// Decodes the tables of treasure that items with magic are in.
    /// - Parameter key: Key of the tables.
    /// - Returns: Tables that each item is in, by the identifiers of the items, or none when the key is absent.
    /// - Throws: `DecodingError` when the data is not valid.
    func decodeLootTables(forKey key: Key) throws -> [UID: Set<UID>] {
        // {"DMG": {"Shield +1": ["Magic Item Table F"]}}
        let tables = try decodeIfPresent([String: [String: [String]]].self, forKey: key) ?? [:]
        return tables.reduce(into: [:]) { lootTables, tables in
            for (name, tableNames) in tables.value {
                lootTables[UID(name, source: tables.key)] = Set(tableNames.map { tableName in
                    UID(string: tableName) ?? UID(tableName, source: "DMG")
                })
            }
        }
    }
}
