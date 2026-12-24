//
//  Item+SpeedChanges+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ItemSpeedChangesCodableTests {
    @Test
    func `Speeds and equalities`() throws {
        try testCodable(
            json: """
            {
                "static": {
                    "swim": 60
                },
                "equal": {
                    "climb": "walk"
                }
            }
            """,
            value: Item.SpeedChanges(equalities: [.climb: .walk], speeds: [.swim: 60]),
        )
    }

    @Test
    func `Multiplied speed`() throws {
        try testCodable(
            json: """
            {
                "equal": {
                    "fly": "walk"
                },
                "multiply": {
                    "fly": 2
                }
            }
            """,
            value: Item.SpeedChanges(equalities: [.fly: .walk], multipliers: [.fly: 2]),
        )
    }

    @Test
    func `Bonuses`() throws {
        try testCodable(
            json: """
            {
                "bonus": {
                    "*": 5,
                    "walk": 10
                }
            }
            """,
            value: Item.SpeedChanges(bonuses: [.walk: 10], bonusToAll: 5),
        )
    }

    @Test
    func `Unknown speed`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Item.SpeedChanges.self, from: Data(#"{"bonus": {"teleport": 5}}"#.utf8))
        }
    }
}
