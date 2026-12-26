//
//  OptionalFeatures+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension OptionalFeatures {
    enum CodingKeys: String, CodingKey {
        case optionalFeatures = "optionalfeature"
        case meta = "_meta"
    }
}
