//
//  Vehicles+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Vehicles {
    enum CodingKeys: String, CodingKey {
        case vehicle
        case upgrade = "vehicleUpgrade"
        case meta = "_meta"
    }
}
