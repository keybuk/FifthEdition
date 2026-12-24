//
//  VehicleCapacity+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension VehicleCapacity {
    enum CodingKeys: String, CodingKey {
        case crew = "capCrew"
        case crewNote = "capCrewNote"
        case passengers = "capPassenger"
    }
}
