//
//  TreasureHoard+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct TreasureHoardCodableTests {
    @Test
    func `Treasure hoard`() throws {
        try testCodable(
            json: """
            {
                "name": "Challenge 0-4",
                "source": "DMG",
                "page": 137,
                "crMin": 0,
                "crMax": 4,
                "coins": {
                    "gp": "2d6 × 10"
                },
                "table": [
                    {
                        "min": 1,
                        "max": 6
                    },
                    {
                        "min": 7,
                        "max": 44,
                        "gems": {
                            "type": 10,
                            "amount": "2d6"
                        },
                        "magicItems": [
                            {
                                "type": "A",
                                "amount": "1d6"
                            },
                            {
                                "type": "F",
                                "amount": "1"
                            }
                        ]
                    },
                    {
                        "min": 45,
                        "max": 100,
                        "artObjects": {
                            "type": 25,
                            "amount": "2d4"
                        }
                    }
                ]
            }
            """,
            value: TreasureHoard(
                name: "Challenge 0-4",
                source: "DMG",
                page: 137,
                challengeRatings: 0...4,
                coins: [.gold: .dice(.d6, count: 2) * 10],
                rows: [
                    .init(rolls: 1...6),
                    .init(
                        rolls: 7...44,
                        gemstones: .init(amount: .dice(.d6, count: 2), value: .fixed(10)),
                        magicItems: [
                            .init(amount: .dice(.d6), table: .fixed(.lettered(.a))),
                            .init(amount: 1, table: .fixed(.lettered(.f))),
                        ],
                    ),
                    .init(rolls: 45...100, artObjects: .init(amount: .dice(.d4, count: 2), value: .fixed(25))),
                ],
            ),
        )
    }
}
