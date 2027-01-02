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
    func `Vehicles, upgrades, and fluff`() throws {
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
                ],
                "vehicleFluff": [
                    {
                        "name": "Galley",
                        "source": "HB",
                        "entries": [
                            "Also where the cook works."
                        ]
                    }
                ]
            }
            """,
            value: Vehicles(
                vehicles: [.ship(.init(name: "Galley", source: "HB"))],
                upgrades: [
                    VehicleUpgrade(name: "Smooth Sails", source: "HB", types: [.shipMovement], entries: ["Faster."]),
                ],
                fluff: [Fluff(name: "Galley", source: "HB", entries: ["Also where the cook works."])],
            ),
        )
    }
}
