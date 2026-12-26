//
//  MagicVariants+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension MagicVariants {
    enum CodingKeys: String, CodingKey {
        case variants = "magicvariant"
        case lootTables = "linkedLootTables"
        case meta = "_meta"
    }
}

extension MagicVariants: CopyDecodableContainer {
    /// Content from other files that may be copied.
    public typealias DecodingConfiguration = CopyDecodingConfiguration<MagicVariant>

    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied, or `nil` to leave out the copies whose parents
    ///     aren't in the container.
    /// - Throws: ``UnresolvedCopiesError`` when `configuration` is not `nil` and lacks a parent, and `DecodingError`
    ///   when the data is not valid, or a copy leads back to itself.
    init(from decoder: any Decoder, resolvingWith configuration: CopyDecodingConfiguration<MagicVariant>?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        variants = try container.decodeCopies(MagicVariant.self, forKey: .variants, configuration: configuration)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)

        // {"DMG": {"Shield +1": ["Magic Item Table F"]}}
        let tables = try container.decodeIfPresent([String: [String: [String]]].self, forKey: .lootTables) ?? [:]
        lootTables = tables.reduce(into: [:]) { lootTables, tables in
            for (name, tableNames) in tables.value {
                lootTables[UID(name, source: tables.key)] = Set(tableNames.map { tableName in
                    UID(string: tableName) ?? UID(tableName, source: "DMG")
                })
            }
        }
    }
}

extension MagicVariants: Encodable {
    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(variants, forKey: .variants)
        try container.encodeIfPresent(meta, forKey: .meta)

        let tables = lootTables.reduce(into: [String: [String: [String]]]()) { tables, element in
            tables[element.key.source, default: [:]][element.key.name] = element.value.map { table in
                table.source == "DMG" ? table.name : table.string
            }.sorted()
        }
        try container.encodeIfPresent(!tables.isEmpty ? tables : nil, forKey: .lootTables)
    }
}
