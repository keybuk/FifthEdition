//
//  Spells+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import Foundation

extension Spells {
    enum CodingKeys: String, CodingKey {
        case spells = "spell"
        case meta = "_meta"
    }
}

extension Spells: DecodableWithConfiguration {
    /// Content from other files that may be copied.
    public typealias DecodingConfiguration = CopyDecodingConfiguration<Spell>

    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied.
    /// - Throws: ``UnresolvedCopiesError`` when neither the container nor the configuration holds a parent,
    ///   and `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: CopyDecodingConfiguration<Spell>) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        spells = try container.decodeCopies(Spell.self, forKey: .spells, configuration: configuration)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
