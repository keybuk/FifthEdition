//
//  IndividualTreasure+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct IndividualTreasureCodableTests {
    @Test
    func `Individual treasure`() throws {
        try testCodable(
            json: """
            {
                "name": "Challenge 0-4",
                "source": "DMG",
                "page": 136,
                "crMin": 0,
                "crMax": 4,
                "table": [
                    {
                        "min": 1,
                        "max": 95,
                        "coins": {
                            "cp": "4d6 × 100",
                            "ep": "1d6 × 10"
                        }
                    },
                    {
                        "min": 96,
                        "max": 100,
                        "coins": {
                            "pp": "1d6"
                        }
                    }
                ]
            }
            """,
            value: IndividualTreasure(
                name: "Challenge 0-4",
                source: "DMG",
                page: 136,
                challengeRatings: 0...4,
                rows: [
                    .init(rolls: 1...95, coins: [.copper: .dice(.d6, count: 4) * 100, .electrum: .dice(.d6) * 10]),
                    .init(rolls: 96...100, coins: [.platinum: .dice(.d6)]),
                ],
            ),
        )
    }

    @Test
    func `Fractional challenge ratings are in the lowest range`() {
        let treasure = IndividualTreasure(name: "Challenge 0-4", source: "DMG", challengeRatings: 0...4, rows: [])
        #expect(treasure.challengeRatings.contains(.cr(1 / 8)))
        #expect(!treasure.challengeRatings.contains(5))
    }
}
