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
        try self.init(from: decoder, resolvingWith: nil)
    }
}

extension Taxonomy: DecodableWithConfiguration {
    /// Decodes species, each followed by its versions, resolving every copy with parents from among them or the
    /// configuration.
    ///
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied, and species that subspecies may belong to.
    /// - Throws: ``UnresolvedCopiesError`` when a parent, or the species of a subspecies with versions, is in neither,
    ///   and `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: DecodingConfiguration) throws {
        try self.init(from: decoder, resolvingWith: configuration)
    }
}

private extension Taxonomy {
    /// Decodes species, each followed by its versions, resolving copies with parents from among them and the
    /// configuration.
    ///
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files, or `nil` to leave out the copies whose parents aren't in this one,
    ///     and the versions of subspecies whose species isn't.
    /// - Throws: ``UnresolvedCopiesError`` when `configuration` is not `nil` and lacks a parent or species, and
    ///   `DecodingError` when the data is not valid, or a copy leads back to itself.
    init(from decoder: any Decoder, resolvingWith configuration: DecodingConfiguration?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        species = try container.decodeCopiesAndVersions(
            Species.self,
            forKey: .species,
            configuration: configuration?.species,
        )
        let copies = try container.decodeCopyElements(
            Subspecies.self,
            forKey: .subspecies,
            configuration: configuration?.subspecies,
        )
        subspecies = copies.elements.map(\.content)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)

        // A version of a subspecies changes the traits of its species as well as its own, so it starts from both.
        var unresolved = copies.unresolved
        let speciesByUID = species.reduce(into: configuration?.species.parents ?? [:]) { $0[$1.uid] = $1 }
        for (subspecies, decoder) in copies.elements where !subspecies.versions.isEmpty {
            guard let species = speciesByUID[subspecies.species] else {
                unresolved.uids.insert(subspecies.species)
                continue
            }

            let versions = try species.merging(subspecies).decodeVersions(
                from: decoder,
                templates: [:],
                unresolved: &unresolved,
            )
            self.species += versions.map { version in
                var version = version
                version.versionOf = subspecies.uid
                return version
            }
        }
        if configuration != nil, unresolved != UnresolvedCopiesError() {
            throw unresolved
        }
    }
}
