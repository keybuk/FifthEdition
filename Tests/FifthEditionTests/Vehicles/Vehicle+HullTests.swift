//
//  Vehicle+HullTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct VehicleHullCodableTests {
    @Test
    func `Hull`() throws {
        try testCodable(
            json: """
            {
                "ac": 15,
                "acFrom": [
                    "wood"
                ],
                "hp": 300,
                "dt": 20
            }
            """,
            value: Vehicle.Hull(armorClass: 15, materials: ["wood"], hitPoints: .init(300, damageThreshold: 20)),
        )
    }
}
