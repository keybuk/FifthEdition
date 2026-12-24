//
//  Item+Transport+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Item.Transport: Codable {
    enum CodingKeys: String, CodingKey {
        case speed
        case carryingCapacity
        case crew
        case crewMinimum = "crewMin"
        case crewMaximum = "crewMax"
        case armorClass = "vehAc"
        case hitPoints = "vehHp"
        case damageThreshold = "vehDmgThresh"
        case milesPerHour = "vehSpeed"
        case passengers = "capPassenger"
        case cargo = "capCargo"
        case travelCost
        case shippingCost
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        speed = try container.decodeIfPresent(Int.self, forKey: .speed)
        carryingCapacity = try container.decodeIfPresent(Int.self, forKey: .carryingCapacity)
        if let crew = try container.decodeIfPresent(Int.self, forKey: .crew) {
            self.crew = crew...crew
        } else if let minimum = try container.decodeIfPresent(Int.self, forKey: .crewMinimum),
                  let maximum = try container.decodeIfPresent(Int.self, forKey: .crewMaximum)
        {
            guard minimum <= maximum else {
                throw DecodingError.dataCorruptedError(
                    forKey: .crewMaximum,
                    in: container,
                    debugDescription: "Largest crew is smaller than the smallest",
                )
            }
            crew = minimum...maximum
        }
        armorClass = try container.decodeIfPresent(Int.self, forKey: .armorClass)
        hitPoints = try container.decodeIfPresent(Int.self, forKey: .hitPoints)
        damageThreshold = try container.decodeIfPresent(Int.self, forKey: .damageThreshold)
        milesPerHour = try container.decodeIfPresent(Double.self, forKey: .milesPerHour)
        passengers = try container.decodeIfPresent(Int.self, forKey: .passengers)
        cargo = try container.decodeIfPresent(Double.self, forKey: .cargo)
        travelCost = try container.decodeIfPresent(Int.self, forKey: .travelCost)
        shippingCost = try container.decodeIfPresent(Int.self, forKey: .shippingCost)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(speed, forKey: .speed)
        try container.encodeIfPresent(carryingCapacity, forKey: .carryingCapacity)
        if let crew, crew.lowerBound == crew.upperBound {
            try container.encode(crew.lowerBound, forKey: .crew)
        } else if let crew {
            try container.encode(crew.lowerBound, forKey: .crewMinimum)
            try container.encode(crew.upperBound, forKey: .crewMaximum)
        }
        try container.encodeIfPresent(armorClass, forKey: .armorClass)
        try container.encodeIfPresent(hitPoints, forKey: .hitPoints)
        try container.encodeIfPresent(damageThreshold, forKey: .damageThreshold)
        try container.encodeIfPresent(milesPerHour, forKey: .milesPerHour)
        try container.encodeIfPresent(passengers, forKey: .passengers)
        try container.encodeIfPresent(cargo, forKey: .cargo)
        try container.encodeIfPresent(travelCost, forKey: .travelCost)
        try container.encodeIfPresent(shippingCost, forKey: .shippingCost)
    }
}
