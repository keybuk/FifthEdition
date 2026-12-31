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

extension Taxonomy: CopyDecodableContainer {
    /// Decodes species, each followed by its versions, resolving copies with parents from the container and the
    /// configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied, and species that subspecies may belong to, or
    ///     `nil` to leave out the copies whose parents aren't in the container, and the versions of subspecies whose
    ///     species isn't.
    /// - Throws: ``UnresolvedCopiesError`` when `configuration` is not `nil` and lacks a parent or species, and
    ///   `DecodingError` when the data is not valid, or a copy leads back to itself.
    init(from decoder: any Decoder, resolvingWith configuration: DecodingConfiguration?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        var unresolved = UnresolvedCopiesError()
        species = try container.decodeCopiesAndVersions(
            Species.self,
            forKey: .species,
            configuration: configuration?.species,
            unresolved: &unresolved,
        )
        let copies = try container.decodeCopyElements(
            Subspecies.self,
            forKey: .subspecies,
            configuration: configuration?.subspecies,
        )
        unresolved.formUnion(copies.unresolved)
        let editions = configuration?.subspecies.editions ?? [:]
        subspecies = copies.elements.map { $0.content.inferringEdition(from: editions) }
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)

        // A version of a subspecies changes the traits of its species as well as its own, so it starts from both.
        let speciesByUID = species.reduce(into: configuration?.species.parents ?? [:]) { $0[$1.uid] = $1 }
        for (subspecies, decoder) in copies.elements {
            // A subspecies that FifthEdition encoded has its versions beside it already.
            guard try !VersionElement.elements(from: decoder).isEmpty else { continue }
            guard let species = speciesByUID[subspecies.species] else {
                unresolved.parents[.species, default: []].insert(subspecies.species)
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
                version.subspecies = subspecies.identifier
                return version.inferringEdition(from: editions)
            }
        }
        if configuration != nil, unresolved != UnresolvedCopiesError() {
            throw unresolved
        }
    }
}
