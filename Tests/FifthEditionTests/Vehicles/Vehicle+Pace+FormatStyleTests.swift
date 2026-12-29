//
//  Vehicle+Pace+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct VehiclePaceFormatStyleTests {
    @Test
    func `Pace`() {
        let formatted = Vehicle.Pace(50).formatted(.vehiclePace().locale(Locale(identifier: "en_US")))
        #expect(formatted == "50 miles per hour (1,200 miles per day)")
    }

    @Test
    func `Pace that is abbreviated`() {
        let formatted = Vehicle.Pace(4.5).formatted(.vehiclePace(width: .abbreviated))
        #expect(formatted == "4½ mph")
    }

    @Test
    func `Pace of one movement`() {
        let formatted = ([.fly: 4.5] as [Movement: Vehicle.Pace]).formatted(.vehiclePaces())
        #expect(formatted == "4½ mph")
    }

    @Test
    func `Paces`() {
        let formatted = ([.swim: 3, .fly: 4] as [Movement: Vehicle.Pace])
            .formatted(.vehiclePaces(case: .lowercased).locale(Locale(identifier: "en_US")))
        #expect(formatted == "fly 4 mph, swim 3 mph")
    }
}
