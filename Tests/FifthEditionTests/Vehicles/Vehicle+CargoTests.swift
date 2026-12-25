//
//  Vehicle+CargoTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct VehicleCargoCodableTests {
    @Test
    func `Cargo by weight`() throws {
        try testCodable(
            json: """
            0.5
            """,
            value: Vehicle.Cargo.tons(0.5),
        )
    }

    @Test
    func `Cargo that is described`() throws {
        try testCodable(
            json: """
            "crew and passengers' normal gear"
            """,
            value: Vehicle.Cargo.special("crew and passengers' normal gear"),
        )
    }
}
