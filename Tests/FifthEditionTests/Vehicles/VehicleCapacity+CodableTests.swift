//
//  VehicleCapacity+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct VehicleCapacityCodableTests {
    @Test
    func `Capacity`() throws {
        try testCodable(
            json: """
            {
                "capCrew": 12,
                "capCrewNote": "(plus the {@creature treant})",
                "capPassenger": 5
            }
            """,
            value: VehicleCapacity(crew: 12, crewNote: "(plus the {@creature treant})", passengers: 5),
        )
    }

    @Test
    func `Nothing given`() throws {
        try testCodable(
            json: """
            {}
            """,
            value: VehicleCapacity(),
        )
    }
}
