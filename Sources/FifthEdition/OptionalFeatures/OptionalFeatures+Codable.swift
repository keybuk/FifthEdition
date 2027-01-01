//
//  OptionalFeatures+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension OptionalFeatures {
    enum CodingKeys: String, CodingKey {
        case optionalFeatures = "optionalfeature"
        case fluff = "optionalfeatureFluff"
        case meta = "_meta"
    }
}

extension OptionalFeatures: DecodableWithConfiguration {
    /// Decodes the container, giving its content the edition of its source.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Edition of each source, for the content that doesn't say which it is for.
    /// - Throws: ``UnresolvedCopiesError`` when fluff is a copy of other fluff that isn't in the container, and
    ///   `DecodingError` when the data is not valid.
    public init(from decoder: any Decoder, configuration: SourceEditions) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        optionalFeatures = try container.decodeContentsIfPresent(
            OptionalFeature.self,
            forKey: .optionalFeatures,
            editions: configuration,
        )
        fluff = try container.decodeCopies(
            Fluff<OptionalFeature>.self,
            forKey: .fluff,
            configuration: CopyDecodingConfiguration(editions: [:]),
        )
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
