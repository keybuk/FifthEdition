//
//  Backgrounds+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Backgrounds {
    enum CodingKeys: String, CodingKey {
        case backgrounds = "background"
        case meta = "_meta"
    }
}

extension Backgrounds: DecodableWithConfiguration {
    /// Content from other files that may be copied.
    public typealias DecodingConfiguration = CopyDecodingConfiguration<Background>

    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied.
    /// - Throws: ``UnresolvedCopiesError`` when neither the container nor the configuration holds a parent,
    ///   and `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: CopyDecodingConfiguration<Background>) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        backgrounds = try container.decodeCopies(Background.self, forKey: .backgrounds, configuration: configuration)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
