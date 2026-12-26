//
//  LegendaryGroups+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension LegendaryGroups {
    enum CodingKeys: String, CodingKey {
        case legendaryGroups = "legendaryGroup"
        case meta = "_meta"
    }
}

extension LegendaryGroups: CopyDecodableContainer {
    /// Content from other files that may be copied.
    public typealias DecodingConfiguration = CopyDecodingConfiguration<LegendaryGroup>

    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied, or `nil` to leave out the copies whose parents
    ///     aren't in the container.
    /// - Throws: ``UnresolvedCopiesError`` when `configuration` is not `nil` and lacks a parent or template, and
    ///   `DecodingError` when the data is not valid, or a copy leads back to itself.
    init(from decoder: any Decoder, resolvingWith configuration: CopyDecodingConfiguration<LegendaryGroup>?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        legendaryGroups = try container.decodeCopiesAndVersions(
            LegendaryGroup.self,
            forKey: .legendaryGroups,
            configuration: configuration,
        )
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
