//
//  VehiclesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct VehiclesCodableTests {
    @Test
    func `Vehicles and upgrades`() throws {
        try testCodable(
            json: """
            {
                "vehicle": [
                    {
                        "vehicleType": "SHIP",
                        "name": "Galley",
                        "source": "HB"
                    }
                ],
                "vehicleUpgrade": [
                    {
                        "name": "Smooth Sails",
                        "entries": [
                            "Faster."
                        ],
                        "source": "HB",
                        "upgradeType": [
                            "SHP:M"
                        ]
                    }
                ]
            }
            """,
            value: Vehicles(
                vehicle: [.ship(.init(name: "Galley", source: "HB"))],
                upgrade: [
                    VehicleUpgrade(name: "Smooth Sails", source: "HB", types: [.shipMovement], entries: ["Faster."]),
                ],
            ),
        )
    }
}
