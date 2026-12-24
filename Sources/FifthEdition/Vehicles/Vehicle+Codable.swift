//
//  Vehicle+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Vehicle: Codable {
    /// Keys of the properties that are not those of the type that describes the vehicle.
    enum CodingKeys: String, CodingKey {
        case vehicleType
        case terrains = "terrain"
        case capCrew
        case capCrewNote
        case capPassenger
        case cargo = "capCargo"
        case dimensions
    }

    /// Kind of vehicle.
    private enum VehicleType: String, Codable {
        case creature = "CREATURE"
        case elementalAirship = "ELEMENTAL_AIRSHIP"
        case infernalWarMachine = "INFWAR"
        case object = "OBJECT"
        case ship = "SHIP"
        case spelljammer = "SPELLJAMMER"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        switch try container.decodeIfPresent(VehicleType.self, forKey: .vehicleType) ?? .ship {
        // {"vehicleType": "CREATURE", "terrain": ["land"], "name": "Stahlmaster", "cr": "3"}
        case .creature:
            self = try .creature(
                Creature(from: decoder),
                terrains: container.decodeIfPresent(Set<VehicleTerrain>.self, forKey: .terrains) ?? [],
            )

        // {"vehicleType": "ELEMENTAL_AIRSHIP", "name": "Lyrandar Skyskiff", "station": []}
        case .elementalAirship: self = try .elementalAirship(ElementalAirship(from: decoder))

        // {"vehicleType": "INFWAR", "name": "Demon Grinder", "actionStation": []}
        case .infernalWarMachine: self = try .infernalWarMachine(InfernalWarMachine(from: decoder))

        // {"vehicleType": "OBJECT", "terrain": ["sea"], "name": "Apparatus of Kwalish", "capCrew": 1}
        case .object:
            self = try .object(
                Object(from: decoder),
                terrains: container.decodeIfPresent(Set<VehicleTerrain>.self, forKey: .terrains) ?? [],
                capacity: VehicleCapacity(from: decoder),
                cargo: container.decodeIfPresent(VehicleCargo.self, forKey: .cargo),
                dimensions: container.decodeIfPresent(VehicleDimensions.self, forKey: .dimensions),
            )

        // {"vehicleType": "SHIP", "name": "Galley", "hull": {}}
        case .ship: self = try .ship(Ship(from: decoder))

        // {"vehicleType": "SPELLJAMMER", "name": "Nautiloid", "weapon": []}
        case .spelljammer: self = try .spelljammer(Spelljammer(from: decoder))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case let .creature(creature, terrains):
            try container.encode(VehicleType.creature, forKey: .vehicleType)
            try container.encodeIfPresent(!terrains.isEmpty ? terrains : nil, forKey: .terrains)
            try creature.encode(to: encoder)
        case let .elementalAirship(elementalAirship):
            try container.encode(VehicleType.elementalAirship, forKey: .vehicleType)
            try elementalAirship.encode(to: encoder)
        case let .infernalWarMachine(infernalWarMachine):
            try container.encode(VehicleType.infernalWarMachine, forKey: .vehicleType)
            try infernalWarMachine.encode(to: encoder)
        case let .object(object, terrains, capacity, cargo, dimensions):
            try container.encode(VehicleType.object, forKey: .vehicleType)
            try container.encodeIfPresent(!terrains.isEmpty ? terrains : nil, forKey: .terrains)
            try capacity.encode(to: encoder)
            try container.encodeIfPresent(cargo, forKey: .cargo)
            try container.encodeIfPresent(dimensions, forKey: .dimensions)
            try object.encode(to: encoder)
        case let .ship(ship):
            try container.encode(VehicleType.ship, forKey: .vehicleType)
            try ship.encode(to: encoder)
        case let .spelljammer(spelljammer):
            try container.encode(VehicleType.spelljammer, forKey: .vehicleType)
            try spelljammer.encode(to: encoder)
        }
    }
}
