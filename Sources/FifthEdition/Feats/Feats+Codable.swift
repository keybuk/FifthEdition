//
//  Feats+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Feats {
    enum CodingKeys: String, CodingKey {
        case feats = "feat"
        case meta = "_meta"
    }
}

extension Feats: DecodableWithConfiguration {
    /// Content from other files that may be copied.
    public typealias DecodingConfiguration = CopyDecodingConfiguration<Feat>

    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied.
    /// - Throws: ``UnresolvedCopiesError`` when neither the container nor the configuration holds a parent,
    ///   and `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: CopyDecodingConfiguration<Feat>) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        feats = try container.decodeCopiesAndVersions(Feat.self, forKey: .feats, configuration: configuration)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
