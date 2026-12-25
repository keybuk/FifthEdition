//
//  Vehicle+Capacity+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct VehicleCapacityFormatStyleTests {
    @Test
    func `Capacity`() {
        let formatted = Vehicle.Capacity(crew: 1500, passengers: 10)
            .formatted(.vehicleCapacity.locale(Locale(identifier: "en_US")))
        #expect(formatted == "1,500 crew, 10 passengers")
    }

    @Test
    func `Capacity for one passenger`() {
        let formatted = Vehicle.Capacity(passengers: 1).formatted()
        #expect(formatted == "1 passenger")
    }

    @Test
    func `Capacity with a note about the crew`() {
        let formatted = Vehicle.Capacity(crew: 12, crewNote: "(plus the {@creature treant})").formatted()
        #expect(formatted == "12 crew (plus the treant)")
    }
}
