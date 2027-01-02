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

extension MagicVariants: DecodableWithConfiguration {
    /// Content from other files that may be copied.
    public typealias DecodingConfiguration = CopyDecodingConfiguration<MagicVariant>

    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied.
    /// - Throws: ``UnresolvedCopiesError`` when neither the container nor the configuration holds a parent,
    ///   and `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: CopyDecodingConfiguration<MagicVariant>) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        variants = try container.decodeCopies(MagicVariant.self, forKey: .variants, configuration: configuration)
        lootTables = try container.decodeLootTables(forKey: .lootTables)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}

extension MagicVariants: Encodable {
    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(variants, forKey: .variants)
        try container.encodeLootTables(lootTables, forKey: .lootTables)
        try container.encodeIfPresent(meta, forKey: .meta)
    }
}
