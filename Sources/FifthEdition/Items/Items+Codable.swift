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

extension Items: Decodable {
    /// Decodes items, resolving the copies whose parents are among them and leaving out the rest.
    ///
    /// - Parameter decoder: Decoder to read data from.
    /// - Throws: `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        item = try container.decodeCopies(Item.self, forKey: .item, configuration: nil)
        group = try container.decodeCopies(Item.self, forKey: .group, configuration: nil)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}

extension Items: DecodableWithConfiguration {
    /// Decodes items, resolving every copy with parents from among them or the configuration.
    ///
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied.
    /// - Throws: ``UnresolvedCopiesError`` when a parent is in neither, and `DecodingError` when the data is not valid,
    ///   or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: DecodingConfiguration) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        item = try container.decodeCopies(Item.self, forKey: .item, configuration: configuration.item)
        group = try container.decodeCopies(Item.self, forKey: .group, configuration: configuration.group)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
