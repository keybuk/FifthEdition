//
//  KeyedDecodingContainer+Species.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

extension KeyedDecodingContainer {
    /// Decodes species, each followed by its versions, and subspecies.
    ///
    /// The versions of a subspecies are species, and come after the rest.
    ///
    /// - Parameters:
    ///   - speciesKey: Key of the species.
    ///   - subspeciesKey: Key of the subspecies.
    ///   - configuration: Configuration that holds the parents from other files, and the species that subspecies may
    ///     belong to.
    ///   - unresolved: Error to which the parents and species that are missing are added.
    /// - Returns: The species and the subspecies in order, without those that are missing a parent.
    /// - Throws: `DecodingError` when the data is not valid, a copy leads back to itself, or can't make a change.
    func decodeSpecies(
        forKey speciesKey: Key,
        subspeciesKey: Key,
        configuration: Taxonomy.DecodingConfiguration,
        unresolved: inout UnresolvedCopiesError,
    ) throws -> (species: [Species], subspecies: [Subspecies]) {
        var species = try decodeCopiesAndVersions(
            Species.self,
            forKey: speciesKey,
            configuration: configuration.species,
            unresolved: &unresolved,
        )
        let copies = try decodeCopyElements(
            Subspecies.self,
            forKey: subspeciesKey,
            configuration: configuration.subspecies,
        )
        unresolved.formUnion(copies.unresolved)
        let editions = configuration.subspecies.editions

        // A version of a subspecies changes the traits of its species as well as its own, so it starts from both.
        let speciesByUID = species.reduce(into: configuration.species.parents) { $0[$1.uid] = $1 }
        for (subspecies, decoder) in copies.elements {
            // A subspecies that FifthEdition encoded has its versions beside it already.
            guard try !VersionElement.elements(from: decoder).isEmpty else { continue }
            guard let parent = speciesByUID[subspecies.species] else {
                unresolved.parents[.species, default: []].insert(subspecies.species)
                continue
            }

            let versions = try parent.merging(subspecies).decodeVersions(
                from: decoder,
                templates: [:],
                unresolved: &unresolved,
            )
            species += versions.map { version in
                var version = version
                version.versionOf = subspecies.uid
                version.subspecies = subspecies.identifier
                return version.inferringEdition(from: editions)
            }
        }
        return (species, copies.elements.map { $0.content.inferringEdition(from: editions) })
    }
}
