//
//  TrapsAndHazards+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension TrapsAndHazards {
    enum CodingKeys: String, CodingKey {
        case trap
        case hazard
        case meta = "_meta"
    }
}
