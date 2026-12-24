//
//  Taxonomy+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Taxonomy {
    enum CodingKeys: String, CodingKey {
        case species = "race"
        case subspecies = "subrace"
        case meta = "_meta"
    }
}
