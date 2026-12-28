//
//  DragonHoard+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct DragonHoardCodableTests {
    @Test
    func `Dragon hoard`() throws {
        try testCodable(
            json: """
            {
                "name": "Wyrmling",
                "source": "FTD",
                "page": 72,
                "coins": {
                    "cp": "12d6 × 100"
                },
                "gems": {
                    "type": 10,
                    "amount": "2d8"
                },
                "artObjects": {
                    "type": 25,
                    "amount": "1d4"
                },
                "magicItems": [
                    {
                        "type": "A",
                        "amount": "1d8"
                    }
                ],
                "dragonMundaneItems": {
                    "amount": "1d6"
                }
            }
            """,
            value: DragonHoard(
                name: "Wyrmling",
                source: "FTD",
                page: 72,
                coins: [.copper: .dice(.d6, count: 12) * 100],
                mundaneItems: .dice(.d6),
                gemstones: .init(amount: .dice(.d8, count: 2), value: .fixed(10)),
                artObjects: .init(amount: .dice(.d4), value: .fixed(25)),
                magicItems: [.init(amount: .dice(.d8), table: .fixed(.lettered(.a)))],
            ),
        )
    }
}
