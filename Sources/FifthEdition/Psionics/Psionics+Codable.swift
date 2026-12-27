//
//  Psionics+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Foundation

extension Psionics {
    enum CodingKeys: String, CodingKey {
        case psionics = "psionic"
        case meta = "_meta"
    }
}

extension Psionics: CopyDecodableContainer {
    /// Content from other files that may be copied.
    public typealias DecodingConfiguration = CopyDecodingConfiguration<Psionic>

    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied, or `nil` to leave out the copies whose parents
    ///     aren't in the container.
    /// - Throws: ``UnresolvedCopiesError`` when `configuration` is not `nil` and lacks a parent, and `DecodingError`
    ///   when the data is not valid, or a copy leads back to itself.
    init(from decoder: any Decoder, resolvingWith configuration: CopyDecodingConfiguration<Psionic>?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        psionics = try container.decodeCopies(Psionic.self, forKey: .psionics, configuration: configuration)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
