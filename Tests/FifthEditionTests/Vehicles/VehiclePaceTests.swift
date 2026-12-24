//
//  VehiclePaceTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct VehiclePaceTests {
    @Test
    func `milesPerDay is 24 hours of travel`() {
        #expect((4.5 as VehiclePace).milesPerDay == 108)
    }
}
