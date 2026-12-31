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
    }
}

extension ConditionsAndDiseases: DecodableWithConfiguration {
    /// Decodes the container, giving its content the edition of its source.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Edition of each source, for the content that doesn't say which it is for.
    /// - Throws: `DecodingError` when the data is not valid.
    public init(from decoder: any Decoder, configuration: SourceEditions) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        conditions = try container.decodeContents(Condition.Rules.self, forKey: .conditions, editions: configuration)
        diseases = try container.decodeContents(Disease.Rules.self, forKey: .diseases, editions: configuration)
        statuses = try container.decodeContents(Status.Rules.self, forKey: .statuses, editions: configuration)
    }
}
