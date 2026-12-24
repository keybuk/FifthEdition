//
//  Items+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Items {
    enum CodingKeys: String, CodingKey {
        case item
        case group = "itemGroup"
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
        item = try container.decodeCopies(Item.self, forKey: .item, configuration: configuration?.item)
        group = try container.decodeCopies(Item.self, forKey: .group, configuration: configuration?.group)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
