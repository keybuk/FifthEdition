//
//  Vehicle+Station+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct VehicleStationCodableTests {
    @Test
    func `Station with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Helm",
                "entries": [
                    "Steer."
                ]
            }
            """,
            value: Vehicle.Station(name: "Helm", entries: ["Steer."]),
        )
    }

    @Test
    func `Station with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Ballistae",
                "size": [
                    "M"
                ],
                "ac": 15,
                "hp": 50,
                "count": 2,
                "crew": 3,
                "costs": [
                    {
                        "cost": 5000,
                        "note": "ballista"
                    },
                    {
                        "note": "included in ship cost"
                    }
                ],
                "entries": [
                    "Aim it."
                ],
                "action": [
                    {
                        "name": "Bolt",
                        "entries": [
                            "Fire it."
                        ]
                    }
                ]
            }
            """,
            value: Vehicle.Station(
                name: "Ballistae",
                count: 2,
                crew: 3,
                sizes: [.medium],
                armorClass: 15,
                hitPoints: 50,
                costs: [.init(.copper(5000), note: "ballista"), .init(note: "included in ship cost")],
                entries: ["Aim it."],
                actions: [.init("Bolt", entries: ["Fire it."])],
            ),
        )
    }
}
