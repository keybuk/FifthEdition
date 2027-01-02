//
//  Taxonomy+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Taxonomy {
    enum CodingKeys: String, CodingKey {
        case species = "race"
        case subspecies = "subrace"
        case fluff = "raceFluff"
        case meta = "_meta"
    }
}

extension Taxonomy: DecodableWithConfiguration {
    /// Decodes species, each followed by its versions, resolving copies with parents from the container and the
    /// configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied, and species that subspecies may belong to.
    /// - Throws: ``UnresolvedCopiesError`` when neither the container nor the configuration holds a parent or species,
    ///   and `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: DecodingConfiguration) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        var unresolved = UnresolvedCopiesError()
        (species, subspecies) = try container.decodeSpecies(
            forKey: .species,
            subspeciesKey: .subspecies,
            configuration: configuration,
            unresolved: &unresolved,
        )
        fluff = try container.decodeCopies(
            Fluff<Species>.self,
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
