//
//  Vehicles+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Vehicles {
    enum CodingKeys: String, CodingKey {
        case vehicles = "vehicle"
        case upgrades = "vehicleUpgrade"
        case meta = "_meta"
    }
}
