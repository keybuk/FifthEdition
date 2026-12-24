//
//  VehicleHitPoints+FormatStyleTests.swift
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
        let formatted = VehicleHitPoints(1500).formatted(.vehicleHitPoints().locale(Locale(identifier: "en_US")))
        #expect(formatted == "1,500")
    }

    @Test
    func `Hit points of each`() {
        let formatted = VehicleHitPoints(50, damageThreshold: 5).formatted(.vehicleHitPoints(quantity: .each))
        #expect(formatted == "50 each (damage threshold 5)")
    }

    @Test
    func `Hit points with thresholds`() {
        let formatted = VehicleHitPoints(200, damageThreshold: 10, mishapThreshold: 20).formatted()
        #expect(formatted == "200 (damage threshold 10, mishap threshold 20)")
    }

    @Test
    func `Hit points with a note`() {
        let formatted = VehicleHitPoints(100, note: "-5 ft. speed per 25 damage taken").formatted()
        #expect(formatted == "100; -5 ft. speed per 25 damage taken")
    }
}
