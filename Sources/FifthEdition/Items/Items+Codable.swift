//
//  Items+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Items {
    enum CodingKeys: String, CodingKey {
        case items = "item"
        case groups = "itemGroup"
        case fluff = "itemFluff"
        case meta = "_meta"
    }
}

extension Items: DecodableWithConfiguration {
    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied.
    /// - Throws: ``UnresolvedCopiesError`` when neither the container nor the configuration holds a parent,
    ///   and `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: DecodingConfiguration) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        // List everything that is missing at once, whatever kind it is.
        var unresolved = UnresolvedCopiesError()
        items = try container.decodeCopies(
            Item.self,
            forKey: .items,
            configuration: configuration.items,
            unresolved: &unresolved,
        )
        groups = try container.decodeCopies(
            Item.self,
            forKey: .groups,
            entity: .itemGroup,
            configuration: configuration.groups,
            unresolved: &unresolved,
        )
        fluff = try container.decodeCopies(
            Fluff<Item>.self,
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
