//
//  BastionFacilities+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

extension BastionFacilities {
    enum CodingKeys: String, CodingKey {
        case facilities = "facility"
        case meta = "_meta"
    }
}

extension BastionFacilities: CopyDecodableContainer {
    /// Content from other files that may be copied.
    public typealias DecodingConfiguration = CopyDecodingConfiguration<BastionFacility>

    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied, or `nil` to leave out the copies whose parents
    ///     aren't in the container.
    /// - Throws: ``UnresolvedCopiesError`` when `configuration` is not `nil` and lacks a parent, and `DecodingError`
    ///   when the data is not valid, or a copy leads back to itself.
    init(from decoder: any Decoder, resolvingWith configuration: CopyDecodingConfiguration<BastionFacility>?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        facilities = try container.decodeCopies(BastionFacility.self, forKey: .facilities, configuration: configuration)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
