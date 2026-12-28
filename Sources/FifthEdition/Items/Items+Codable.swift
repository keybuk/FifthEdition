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
        case meta = "_meta"
    }
}

extension Items: CopyDecodableContainer {
    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied, or `nil` to leave out the copies whose parents
    ///     aren't in the container.
    /// - Throws: ``UnresolvedCopiesError`` when `configuration` is not `nil` and lacks a parent, and `DecodingError`
    ///   when the data is not valid, or a copy leads back to itself.
    init(from decoder: any Decoder, resolvingWith configuration: DecodingConfiguration?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        // List everything that is missing at once, whatever kind it is.
        var unresolved = UnresolvedCopiesError()
        items = try container.decodeCopies(
            Item.self,
            forKey: .items,
            configuration: configuration?.items,
            unresolved: &unresolved,
        )
        groups = try container.decodeCopies(
            Item.self,
            forKey: .groups,
            entity: .itemGroup,
            configuration: configuration?.groups,
            unresolved: &unresolved,
        )
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
        if configuration != nil, unresolved != UnresolvedCopiesError() {
            throw unresolved
        }
    }
}
