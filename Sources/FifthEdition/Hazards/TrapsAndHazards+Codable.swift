//
//  TrapsAndHazards+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension TrapsAndHazards {
    enum CodingKeys: String, CodingKey {
        case traps = "trap"
        case hazards = "hazard"
        case meta = "_meta"
    }
}
