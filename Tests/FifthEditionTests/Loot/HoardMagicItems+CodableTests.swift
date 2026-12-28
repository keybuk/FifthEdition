//
//  HoardMagicItems+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct HoardMagicItemsCodableTests {
    @Test
    func `Magic items from one table`() throws {
        try testCodable(
            json: """
            {
                "type": "B",
                "amount": "1d4"
            }
            """,
            value: HoardMagicItems(amount: .dice(.d4), table: .fixed(.lettered(.b))),
        )
    }

    @Test
    func `Magic items by the characters' level`() throws {
        try testCodable(
            json: """
            {
                "type": "randomByLevel",
                "amount": "1d4 - 1"
            }
            """,
            value: HoardMagicItems(amount: .dice(.d4) - 1, table: .characterLevel),
        )
    }

    @Test
    func `Magic items from a rolled table`() throws {
        try testCodable(
            json: """
            {
                "typeTable": [
                    {
                        "min": 1,
                        "max": 100,
                        "type": "G",
                        "typeAltChoose": {
                            "rarity": "rare",
                            "tier": "major"
                        }
                    }
                ],
                "amount": "1d8"
            }
            """,
            value: HoardMagicItems(
                amount: .dice(.d8),
                table: .rolled([
                    .init(rolls: 1...100, type: .lettered(.g), alternative: .init(rarity: .rare, tier: .major)),
                ]),
            ),
        )
    }
}
