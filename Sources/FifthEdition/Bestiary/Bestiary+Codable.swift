//
//  Bestiary+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/3/26.
//

import Foundation

extension Bestiary {
    enum CodingKeys: String, CodingKey {
        case creatures = "monster"
        case meta = "_meta"
    }
}

extension Bestiary: DecodableWithConfiguration {
    /// Content from other files that may be copied.
    public typealias DecodingConfiguration = CopyDecodingConfiguration<Creature>

    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied.
    /// - Throws: ``UnresolvedCopiesError`` when neither the container nor the configuration holds a parent or template,
    ///   and `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: CopyDecodingConfiguration<Creature>) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let creatures = try container.decodeCreatures(forKey: .creatures, configuration: configuration)
        self.creatures = creatures.creatures
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)

        if creatures.unresolved != UnresolvedCopiesError() {
            throw creatures.unresolved
        }
    }
}
