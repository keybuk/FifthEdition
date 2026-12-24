//
//  Item+WeightTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemWeightCodableTests {
    @Test
    func `Weight in pounds`() throws {
        try testCodable(
            json: """
            {
                "name": "Rope",
                "source": "PHB",
                "weight": 0.5
            }
            """,
            value: Item(name: "Rope", source: "PHB", weight: .pounds(0.5)),
        )
    }

    @Test
    func `Weight with a note`() throws {
        try testCodable(
            json: """
            {
                "name": "Waterskin",
                "source": "PHB",
                "weight": 5,
                "weightNote": "(full)"
            }
            """,
            value: Item(name: "Waterskin", source: "PHB", weight: .pounds(5, note: "(full)")),
        )
    }

    @Test
    func `Weight as a multiple`() throws {
        try testCodable(
            json: """
            {
                "name": "Barding",
                "source": "PHB",
                "weightMult": 2
            }
            """,
            value: Item(name: "Barding", source: "PHB", weight: .multiple(2)),
        )
    }
}
