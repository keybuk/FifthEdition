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

extension CultsAndBoons: CopyDecodableContainer {
    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied, or `nil` to leave out the copies whose parents
    ///     aren't in the container.
    /// - Throws: ``UnresolvedCopiesError`` when `configuration` is not `nil` and lacks a parent, and `DecodingError`
    ///   when the data is not valid, or a copy leads back to itself.
    init(from decoder: any Decoder, resolvingWith configuration: DecodingConfiguration?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let cultCopies = try container.decodeCopyElements(
            Cult.self,
            forKey: .cults,
            configuration: configuration?.cults,
        )
        let boonCopies = try container.decodeCopyElements(
            Boon.self,
            forKey: .boons,
            configuration: configuration?.boons,
        )
        cults = cultCopies.elements.map(\.content)
        boons = boonCopies.elements.map(\.content)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)

        // Report the missing parents of both together.
        var unresolved = cultCopies.unresolved
        unresolved.formUnion(boonCopies.unresolved)
        if configuration != nil, unresolved != UnresolvedCopiesError() {
            throw unresolved
        }
    }
}
