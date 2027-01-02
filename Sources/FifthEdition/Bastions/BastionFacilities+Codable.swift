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
        case fluff = "facilityFluff"
        case meta = "_meta"
    }
}

extension BastionFacilities: DecodableWithConfiguration {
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
        facilities = try container.decodeCopies(
            BastionFacility.self,
            forKey: .facilities,
            configuration: configuration.facilities,
            unresolved: &unresolved,
        )
        fluff = try container.decodeCopies(
            Fluff<BastionFacility>.self,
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
