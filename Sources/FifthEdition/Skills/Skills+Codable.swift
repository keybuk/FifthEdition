//
//  Skills+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

extension Skills {
    enum CodingKeys: String, CodingKey {
        case skills = "skill"
        case meta = "_meta"
    }
}
