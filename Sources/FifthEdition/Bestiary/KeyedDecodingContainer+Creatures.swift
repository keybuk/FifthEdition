//
//  KeyedDecodingContainer+Creatures.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

extension KeyedDecodingContainer {
    /// Decodes an array of creatures, each followed by its versions and the stat blocks of its variants.
    /// - Parameters:
    ///   - key: Key of the array.
    ///   - configuration: Configuration that holds templates, and the parents from other files, or `nil` to leave out
    ///     the copies whose parents aren't in the array, and those that apply templates.
    /// - Returns: The creatures in order, and an error that lists what is missing.
    /// - Throws: `DecodingError` when the data is not valid, a copy leads back to itself, or can't make a change.
    func decodeCreatures(
        forKey key: Key,
        configuration: CopyDecodingConfiguration<Creature>?,
    ) throws -> (creatures: [Creature], unresolved: UnresolvedCopiesError) {
        let copies = try decodeCopyElements(Creature.self, forKey: key, configuration: configuration)

        // Each creature is followed by its versions, then the stat blocks of its variants, built from it once it is
        // complete.
        let creatures: [Creature] = try copies.elements.flatMap { content, decoder in
            // A creature that FifthEdition encoded has its versions, and those of its variants, beside it already.
            let container = try decoder.container(keyedBy: Creature.CodingKeys.self)
            guard !container.contains(.versionUIDs), !container.contains(.versionOf) else { return [content] }

            var creature = content
            let versions = try creature.decodeVersions(from: decoder)
            let variantVersions: [Creature]
            do {
                variantVersions = try creature.variantVersions()
            } catch {
                throw DecodingError.dataCorrupted(DecodingError.Context(
                    codingPath: decoder.codingPath,
                    debugDescription: "Cannot make the stat block of a variant: \(error)",
                ))
            }
            creature.versions += variantVersions.map(\.uid)
            return [creature] + versions + variantVersions
        }
        guard let configuration else { return (creatures, copies.unresolved) }
        return (creatures.map { $0.inferringEdition(from: configuration.editions) }, copies.unresolved)
    }
}
