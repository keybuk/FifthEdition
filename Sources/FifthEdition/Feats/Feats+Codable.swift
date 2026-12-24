//
//  Feats+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Feats {
    enum CodingKeys: String, CodingKey {
        case feat
        case meta = "_meta"
    }
}

extension Feats: Decodable {
    /// Decodes feats, each followed by its versions, resolving the copies whose parents are among them and leaving out
    /// the rest.
    ///
    /// - Parameter decoder: Decoder to read data from.
    /// - Throws: `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        feat = try container.decodeCopiesAndVersions(Feat.self, forKey: .feat, configuration: nil)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}

extension Feats: DecodableWithConfiguration {
    /// Decodes feats, each followed by its versions, resolving every copy with parents from among them or the
    /// configuration.
    ///
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied.
    /// - Throws: ``UnresolvedCopiesError`` when a parent is in neither, and `DecodingError` when the data is not valid,
    ///   or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: CopyDecodingConfiguration<Feat>) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        feat = try container.decodeCopiesAndVersions(Feat.self, forKey: .feat, configuration: configuration)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
