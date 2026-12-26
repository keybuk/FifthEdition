//
//  Objects+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Objects {
    enum CodingKeys: String, CodingKey {
        case objects = "object"
        case meta = "_meta"
    }
}
