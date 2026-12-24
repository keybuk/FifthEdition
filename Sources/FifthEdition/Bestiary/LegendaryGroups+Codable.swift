//
//  LegendaryGroups+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension LegendaryGroups {
    enum CodingKeys: String, CodingKey {
        case legendaryGroup
        case meta = "_meta"
    }
}

extension LegendaryGroups: Decodable {
    /// Decodes legendary groups, each followed by its versions, resolving the copies whose parents are among them, and
    /// leaving out the rest, along with the copies and versions that apply templates.
    ///
    /// - Parameter decoder: Decoder to read data from.
    /// - Throws: `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        legendaryGroup = try container.decodeCopiesAndVersions(
            LegendaryGroup.self,
            forKey: .legendaryGroup,
            configuration: nil,
        )
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}

extension LegendaryGroups: DecodableWithConfiguration {
    /// Decodes legendary groups, each followed by its versions, resolving every copy with parents from among them or
    /// the configuration, and templates from the configuration.
    ///
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied, and templates that may be applied.
    /// - Throws: ``UnresolvedCopiesError`` when a parent is in neither, or a template is not in the configuration, and
    ///   `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: CopyDecodingConfiguration<LegendaryGroup>) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        legendaryGroup = try container.decodeCopiesAndVersions(
            LegendaryGroup.self,
            forKey: .legendaryGroup,
            configuration: configuration,
        )
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
