//
//  Vehicle+Dimensions+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct VehicleDimensionsFormatStyleTests {
    @Test
    func `Dimensions`() {
        let formatted = Vehicle.Dimensions(length: 1500, width: 30)
            .formatted(.vehicleDimensions().locale(Locale(identifier: "en_US")))
        #expect(formatted == "1,500 ft. by 30 ft.")
    }

    @Test
    func `Dimensions with a slash`() {
        let formatted = Vehicle.Dimensions(length: 90, width: 30).formatted(.vehicleDimensions(separator: .slash))
        #expect(formatted == "90 ft./30 ft.")
    }
}
