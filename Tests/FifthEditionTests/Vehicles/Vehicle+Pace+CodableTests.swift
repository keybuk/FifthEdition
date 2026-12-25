//
//  Vehicle+Pace+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct VehiclePaceCodableTests {
    @Test
    func `Whole miles`() throws {
        try testCodable(
            json: """
            4
            """,
            value: Vehicle.Pace(4),
        )
    }

    @Test
    func `Miles and a fraction`() throws {
        try testCodable(
            json: """
            "4½"
            """,
            value: Vehicle.Pace(4.5),
        )
    }

    @Test
    func `Fraction of a mile`() throws {
        try testCodable(
            json: """
            "¾"
            """,
            value: Vehicle.Pace(0.75),
        )
    }

    @Test(arguments: [#""fast""#, #""4""#, #""½4""#])
    func `Anything but a number throws`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Vehicle.Pace.self, from: Data(json.utf8))
        }
    }
}
