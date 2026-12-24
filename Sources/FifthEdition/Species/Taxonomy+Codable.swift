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
        case meta = "_meta"
    }
}

extension Taxonomy: Decodable {
    /// Decodes species, each followed by its versions, resolving the copies whose parents are among them and leaving
    /// out the rest.
    ///
    /// - Parameter decoder: Decoder to read data from.
    /// - Throws: `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        species = try container.decodeCopiesAndVersions(Species.self, forKey: .species, configuration: nil)
        subspecies = try container.decodeCopies(Subspecies.self, forKey: .subspecies, configuration: nil)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}

extension Taxonomy: DecodableWithConfiguration {
    /// Decodes species, each followed by its versions, resolving every copy with parents from among them or the
    /// configuration.
    ///
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied.
    /// - Throws: ``UnresolvedCopiesError`` when a parent is in neither, and `DecodingError` when the data is not valid,
    ///   or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: DecodingConfiguration) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        species = try container.decodeCopiesAndVersions(
            Species.self,
            forKey: .species,
            configuration: configuration.species,
        )
        subspecies = try container.decodeCopies(
            Subspecies.self,
            forKey: .subspecies,
            configuration: configuration.subspecies,
        )
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
