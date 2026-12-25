//
//  Vehicle+HitPointsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct VehicleHitPointsCodableTests {
    @Test
    func `Hit points`() throws {
        try testCodable(
            json: """
            {
                "hp": 100
            }
            """,
            value: Vehicle.HitPoints(100),
        )
    }

    @Test
    func `Hit points with all properties`() throws {
        try testCodable(
            json: """
            {
                "hp": 200,
                "hpNote": "-5 ft. speed per 25 damage taken",
                "dt": 10,
                "mt": 20
            }
            """,
            value: Vehicle.HitPoints(
                200,
                note: "-5 ft. speed per 25 damage taken",
                damageThreshold: 10,
                mishapThreshold: 20,
            ),
        )
    }
}
