//
//  EncounterTables+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

extension EncounterTables {
    enum CodingKeys: String, CodingKey {
        case groups = "encounter"
        case meta = "_meta"
    }
}

extension EncounterTables: DecodableWithConfiguration {
    /// Decodes the container, giving its content the edition of its source.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Edition of each source, for the content that doesn't say which it is for.
    /// - Throws: `DecodingError` when the data is not valid.
    public init(from decoder: any Decoder, configuration: SourceEditions) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        groups = try container.decodeContents(EncounterTableGroup.self, forKey: .groups, editions: configuration)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
