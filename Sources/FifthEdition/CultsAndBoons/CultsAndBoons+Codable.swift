//
//  CultsAndBoons+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Foundation

extension CultsAndBoons {
    enum CodingKeys: String, CodingKey {
        case cults = "cult"
        case boons = "boon"
        case meta = "_meta"
    }
}

extension CultsAndBoons: DecodableWithConfiguration {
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
        cults = try container.decodeCopies(
            Cult.self,
            forKey: .cults,
            configuration: configuration.cults,
            unresolved: &unresolved,
        )
        boons = try container.decodeCopies(
            Boon.self,
            forKey: .boons,
            configuration: configuration.boons,
            unresolved: &unresolved,
        )
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
        if unresolved != UnresolvedCopiesError() {
            throw unresolved
        }
    }
}
