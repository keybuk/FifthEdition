//
//  Vehicle+HitPoints+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct VehicleHitPointsFormatStyleTests {
    @Test
    func `Hit points`() {
        let formatted = Vehicle.HitPoints(1500).formatted(.vehicleHitPoints().locale(Locale(identifier: "en_US")))
        #expect(formatted == "1,500")
    }

    @Test
    func `Hit points of each`() {
        let formatted = Vehicle.HitPoints(50, damageThreshold: 5).formatted(.vehicleHitPoints(quantity: .each))
        #expect(formatted == "50 each (damage threshold 5)")
    }

    @Test
    func `Hit points with thresholds`() {
        let formatted = Vehicle.HitPoints(200, damageThreshold: 10, mishapThreshold: 20)
            .formatted(.vehicleHitPoints().locale(Locale(identifier: "en_US")))
        #expect(formatted == "200 (damage threshold 10, mishap threshold 20)")
    }

    @Test
    func `Hit points with a note`() {
        let formatted = Vehicle.HitPoints(100, note: "-5 ft. speed per 25 damage taken").formatted()
        #expect(formatted == "100; -5 ft. speed per 25 damage taken")
    }
}
