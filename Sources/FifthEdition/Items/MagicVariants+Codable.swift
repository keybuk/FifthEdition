//
//  MagicVariants+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension MagicVariants {
    enum CodingKeys: String, CodingKey {
        case variant = "magicvariant"
        case lootTables = "linkedLootTables"
        case meta = "_meta"
    }
}

extension MagicVariants: Decodable {
    /// Decodes magic variants, resolving the copies whose parents are among them and leaving out the rest.
    ///
    /// - Parameter decoder: Decoder to read data from.
    /// - Throws: `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder) throws {
        try self.init(from: decoder, parents: nil)
    }
}

extension MagicVariants: DecodableWithConfiguration {
    /// Decodes magic variants, resolving every copy with parents from among them or the configuration.
    ///
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Magic variants from other files that may be copied.
    /// - Throws: ``UnresolvedCopiesError`` when a parent is in neither, and `DecodingError` when the data is not valid,
    ///   or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: CopyDecodingConfiguration<MagicVariant>) throws {
        try self.init(from: decoder, parents: configuration)
    }

    /// Decodes magic variants.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Magic variants that may be copied, or `nil` to leave out the copies of any others.
    /// - Throws: ``UnresolvedCopiesError`` when a parent is missing, and `DecodingError` when the data is not valid.
    private init(from decoder: any Decoder, parents configuration: CopyDecodingConfiguration<MagicVariant>?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        variant = try container.decodeCopies(MagicVariant.self, forKey: .variant, configuration: configuration)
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
        try container.encode(variant, forKey: .variant)
        try container.encodeIfPresent(meta, forKey: .meta)

        let tables = lootTables.reduce(into: [String: [String: [String]]]()) { tables, element in
            tables[element.key.source, default: [:]][element.key.name] = element.value.map { table in
                table.source == "DMG" ? table.name : table.string
            }.sorted()
        }
        try container.encodeIfPresent(!tables.isEmpty ? tables : nil, forKey: .lootTables)
    }
}
