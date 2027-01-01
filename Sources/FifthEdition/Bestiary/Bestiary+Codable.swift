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
        case fluff = "monsterFluff"
        case meta = "_meta"
    }
}

extension Bestiary: DecodableWithConfiguration {
    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied.
    /// - Throws: ``UnresolvedCopiesError`` when neither the container nor the configuration holds a parent or template,
    ///   and `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: DecodingConfiguration) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let creatures = try container.decodeCreatures(forKey: .creatures, configuration: configuration.creatures)
        self.creatures = creatures.creatures

        // List everything that is missing at once, whatever kind it is.
        var unresolved = creatures.unresolved
        fluff = try container.decodeCopies(
            Fluff<Creature>.self,
            forKey: .fluff,
            configuration: configuration.fluff,
            unresolved: &unresolved,
        )
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
        if unresolved != UnresolvedCopiesError() {
            throw unresolved
        }
    }
}
