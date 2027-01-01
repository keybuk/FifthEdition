//
//  ConditionsAndDiseases+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Foundation

extension ConditionsAndDiseases {
    enum CodingKeys: String, CodingKey {
        case conditions = "condition"
        case diseases = "disease"
        case statuses = "status"
        case conditionFluff
        case diseaseFluff
        case statusFluff
        case meta = "_meta"
    }
}

extension ConditionsAndDiseases: DecodableWithConfiguration {
    /// Decodes the container, giving its content the edition of its source.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Edition of each source, for the content that doesn't say which it is for.
    /// - Throws: ``UnresolvedCopiesError`` when fluff is a copy of other fluff that isn't in the container, and
    ///   `DecodingError` when the data is not valid.
    public init(from decoder: any Decoder, configuration: SourceEditions) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        conditions = try container.decodeContentsIfPresent(
            Condition.Rules.self,
            forKey: .conditions,
            editions: configuration,
        )
        diseases = try container.decodeContentsIfPresent(
            Disease.Rules.self,
            forKey: .diseases,
            editions: configuration,
        )
        statuses = try container.decodeContentsIfPresent(
            Status.Rules.self,
            forKey: .statuses,
            editions: configuration,
        )

        // List everything that is missing at once, whatever kind it is.
        var unresolved = UnresolvedCopiesError()
        conditionFluff = try container.decodeCopies(
            Fluff<Condition.Rules>.self,
            forKey: .conditionFluff,
            configuration: CopyDecodingConfiguration(editions: [:]),
            unresolved: &unresolved,
        )
        diseaseFluff = try container.decodeCopies(
            Fluff<Disease.Rules>.self,
            forKey: .diseaseFluff,
            configuration: CopyDecodingConfiguration(editions: [:]),
            unresolved: &unresolved,
        )
        statusFluff = try container.decodeCopies(
            Fluff<Status.Rules>.self,
            forKey: .statusFluff,
            configuration: CopyDecodingConfiguration(editions: [:]),
            unresolved: &unresolved,
        )
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
        if unresolved != UnresolvedCopiesError() {
            throw unresolved
        }
    }
}
