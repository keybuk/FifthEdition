//
//  Deities+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation

extension Deities {
    enum CodingKeys: String, CodingKey {
        case deities = "deity"
        case meta = "_meta"
    }
}

extension Deities: DecodableWithConfiguration {
    /// Content from other files that may be copied.
    public typealias DecodingConfiguration = CopyDecodingConfiguration<Deity>

    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied.
    /// - Throws: ``UnresolvedCopiesError`` when neither the container nor the configuration holds a parent,
    ///   and `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: CopyDecodingConfiguration<Deity>) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        deities = try container.decodeCopies(Deity.self, forKey: .deities, configuration: configuration)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
