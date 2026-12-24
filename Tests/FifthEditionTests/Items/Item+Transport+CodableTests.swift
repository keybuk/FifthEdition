//
//  Item+Transport+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemTransportCodableTests {
    @Test
    func `Mount`() throws {
        try testCodable(
            json: """
            {
                "speed": 60,
                "carryingCapacity": 480
            }
            """,
            value: Item.Transport(carryingCapacity: 480, speed: 60),
        )
    }

    @Test
    func `Vehicle`() throws {
        try testCodable(
            json: """
            {
                "crew": 20,
                "vehAc": 15,
                "vehHp": 300,
                "vehDmgThresh": 15,
                "vehSpeed": 4.5,
                "capPassenger": 20,
                "capCargo": 0.5
            }
            """,
            value: Item.Transport(
                armorClass: 15,
                cargo: 0.5,
                crew: 20...20,
                damageThreshold: 15,
                hitPoints: 300,
                milesPerHour: 4.5,
                passengers: 20,
            ),
        )
    }

    @Test
    func `Vehicle with a range of crew`() throws {
        try testCodable(
            json: """
            {
                "crewMin": 6,
                "crewMax": 10,
                "travelCost": 200,
                "shippingCost": 100
            }
            """,
            value: Item.Transport(crew: 6...10, shippingCost: 100, travelCost: 200),
        )
    }
}
