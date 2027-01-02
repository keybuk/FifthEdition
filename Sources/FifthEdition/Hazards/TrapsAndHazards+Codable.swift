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
        case trapFluff
        case hazardFluff
        case meta = "_meta"
    }
}

extension TrapsAndHazards: DecodableWithConfiguration {
    /// Decodes the container, giving its content the edition of its source.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Edition of each source, for the content that doesn't say which it is for.
    /// - Throws: ``UnresolvedCopiesError`` when fluff is a copy of other fluff that isn't in the container, and
    ///   `DecodingError` when the data is not valid.
    public init(from decoder: any Decoder, configuration: SourceEditions) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        traps = try container.decodeContentsIfPresent(Trap.self, forKey: .traps, editions: configuration)
        hazards = try container.decodeContentsIfPresent(Hazard.self, forKey: .hazards, editions: configuration)

        // List everything that is missing at once, whatever kind it is.
        var unresolved = UnresolvedCopiesError()
        trapFluff = try container.decodeCopies(
            Fluff<Trap>.self,
            forKey: .trapFluff,
            configuration: CopyDecodingConfiguration(editions: [:]),
            unresolved: &unresolved,
        )
        hazardFluff = try container.decodeCopies(
            Fluff<Hazard>.self,
            forKey: .hazardFluff,
            configuration: CopyDecodingConfiguration(editions: [:]),
            unresolved: &unresolved,
        )
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
        if unresolved != UnresolvedCopiesError() {
            throw unresolved
        }
    }
}
