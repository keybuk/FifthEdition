//
//  Vehicle+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct VehicleCodableTests {
    @Test
    func `Vehicle that is a creature`() throws {
        try testCodable(
            json: """
            {
                "vehicleType": "CREATURE",
                "terrain": [
                    "land"
                ],
                "name": "Stahlmaster",
                "source": "HB"
            }
            """,
            value: Vehicle.creature(Creature(name: "Stahlmaster", source: "HB"), terrains: [.land]),
        )
    }

    @Test
    func `Elemental airship`() throws {
        try testCodable(
            json: """
            {
                "vehicleType": "ELEMENTAL_AIRSHIP",
                "name": "Skyskiff",
                "source": "HB"
            }
            """,
            value: Vehicle.elementalAirship(ElementalAirship(name: "Skyskiff", source: "HB")),
        )
    }

    @Test
    func `Infernal war machine`() throws {
        try testCodable(
            json: """
            {
                "vehicleType": "INFWAR",
                "name": "Tormentor",
                "source": "HB"
            }
            """,
            value: Vehicle.infernalWarMachine(InfernalWarMachine(name: "Tormentor", source: "HB")),
        )
    }

    @Test
    func `Vehicle that is an object`() throws {
        try testCodable(
            json: """
            {
                "vehicleType": "OBJECT",
                "terrain": [
                    "sea"
                ],
                "name": "Barrel",
                "source": "HB",
                "objectType": "U",
                "capCrew": 1,
                "capPassenger": 1,
                "capCargo": 0.5,
                "dimensions": [
                    "10 ft.",
                    "5 ft."
                ]
            }
            """,
            value: Vehicle.object(
                Object(name: "Barrel", source: "HB", type: .unknown),
                terrains: [.sea],
                capacity: .init(crew: 1, passengers: 1),
                cargo: .tons(0.5),
                dimensions: .init(length: 10, width: 5),
            ),
        )
    }

    @Test
    func `Vehicle that is a ship`() throws {
        try testCodable(
            json: """
            {
                "vehicleType": "SHIP",
                "name": "Galley",
                "source": "HB",
                "pace": 4
            }
            """,
            value: Vehicle.ship(Ship(name: "Galley", source: "HB", pace: 4)),
        )
    }

    @Test
    func `Vehicle of no type is a ship`() throws {
        try testCodable(
            json: """
            {
                "name": "Galley",
                "source": "HB"
            }
            """,
            value: Vehicle.ship(Ship(name: "Galley", source: "HB")),
            encodedJson: """
            {
                "vehicleType": "SHIP",
                "name": "Galley",
                "source": "HB"
            }
            """,
        )
    }

    @Test
    func `Vehicle that is a spelljammer`() throws {
        try testCodable(
            json: """
            {
                "vehicleType": "SPELLJAMMER",
                "name": "Nautiloid",
                "source": "HB"
            }
            """,
            value: Vehicle.spelljammer(Spelljammer(name: "Nautiloid", source: "HB")),
        )
    }

    @Test
    func `Unknown type throws`() {
        let json = #"{"vehicleType": "SUBMARINE", "name": "Nautilus", "source": "HB"}"#
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Vehicle.self, from: Data(json.utf8))
        }
    }
}
