//
//  Bestiary+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/3/26.
//

import Foundation

extension Bestiary {
    enum CodingKeys: String, CodingKey {
        case creature = "monster"
        case meta = "_meta"
    }
}

extension Bestiary: CopyDecodableContainer {
    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied, or `nil` to leave out the copies whose parents
    ///     aren't in the container.
    /// - Throws: ``UnresolvedCopiesError`` when `configuration` is not `nil` and lacks a parent or template, and
    ///   `DecodingError` when the data is not valid, or a copy leads back to itself.
    init(from decoder: any Decoder, resolvingWith configuration: CopyDecodingConfiguration<Creature>?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let copies = try container.decodeCopyElements(Creature.self, forKey: .creature, configuration: configuration)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)

        // Each creature is followed by its versions, then the stat blocks of its variants, built from it once it is
        // complete.
        creature = try copies.elements.flatMap { content, decoder in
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

        if configuration != nil, copies.unresolved != UnresolvedCopiesError() {
            throw copies.unresolved
        }
    }
}
