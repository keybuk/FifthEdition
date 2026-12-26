//
//  Rules+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

extension Rules {
    enum CodingKeys: String, CodingKey {
        case rules = "variantrule"
        case meta = "_meta"
    }
}
