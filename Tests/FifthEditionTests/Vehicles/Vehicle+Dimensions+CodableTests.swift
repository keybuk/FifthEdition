//
//  Vehicle+Dimensions+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct VehicleDimensionsCodableTests {
    @Test
    func `Dimensions`() throws {
        try testCodable(
            json: """
            [
                "1500 ft.",
                "30 ft."
            ]
            """,
            value: Vehicle.Dimensions(length: 1500, width: 30),
        )
    }

    @Test(arguments: [#"["90 ft."]"#, #"["90 ft.", "30 ft.", "20 ft."]"#, #"["90 miles", "30 miles"]"#])
    func `Anything but two distances throws`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Vehicle.Dimensions.self, from: Data(json.utf8))
        }
    }
}
