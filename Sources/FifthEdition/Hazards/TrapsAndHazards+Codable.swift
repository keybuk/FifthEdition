//
//  TrapsAndHazards+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension TrapsAndHazards {
    enum CodingKeys: String, CodingKey {
        case traps = "trap"
        case hazards = "hazard"
        case meta = "_meta"
    }
}

extension TrapsAndHazards: DecodableWithConfiguration {
    /// Decodes the container, giving its content the edition of its source.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Edition of each source, for the content that doesn't say which it is for.
    /// - Throws: `DecodingError` when the data is not valid.
    public init(from decoder: any Decoder, configuration: SourceEditions) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        traps = try container.decodeContents(Trap.self, forKey: .traps, editions: configuration)
        hazards = try container.decodeContents(Hazard.self, forKey: .hazards, editions: configuration)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
