//
//  OptionalFeatures+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension OptionalFeatures {
    enum CodingKeys: String, CodingKey {
        case optionalFeature = "optionalfeature"
        case meta = "_meta"
    }
}
