//
//  LootTablesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct LootTablesCodableTests {
    @Test
    func `Loot tables with one of each`() throws {
        try testCodable(
            json: """
            {
                "individual": [
                    {
                        "name": "Challenge 0-4",
                        "source": "DMG",
                        "crMin": 0,
                        "crMax": 4,
                        "table": []
                    }
                ],
                "hoard": [
                    {
                        "name": "Challenge 0-4",
                        "source": "DMG",
                        "crMin": 0,
                        "crMax": 4,
                        "coins": {},
                        "table": []
                    }
                ],
                "gems": [
                    {
                        "name": "10 gp Gemstones",
                        "source": "DMG",
                        "type": 10,
                        "table": []
                    }
                ],
                "artObjects": [
                    {
                        "name": "25 gp Art Objects",
                        "source": "DMG",
                        "type": 25,
                        "table": []
                    }
                ],
                "magicItems": [
                    {
                        "name": "Magic Item Table A",
                        "source": "DMG",
                        "type": "A",
                        "table": []
                    }
                ],
                "dragonMundaneItems": [
                    {
                        "min": 1,
                        "max": 100,
                        "item": "A dented helm"
                    }
                ]
            }
            """,
            value: LootTables(
                individualTreasures: [
                    IndividualTreasure(name: "Challenge 0-4", source: "DMG", challengeRatings: 0...4, rows: []),
                ],
                hoards: [TreasureHoard(
                    name: "Challenge 0-4",
                    source: "DMG",
                    challengeRatings: 0...4,
                    coins: [:],
                    rows: [],
                )],
                gemstones: [ValuablesTable(name: "10 gp Gemstones", source: "DMG", value: 10, rows: [])],
                artObjects: [ValuablesTable(name: "25 gp Art Objects", source: "DMG", value: 25, rows: [])],
                magicItems: [MagicItemTable(name: "Magic Item Table A", source: "DMG", type: .lettered(.a), rows: [])],
                dragonMundaneItems: [LootItem(rolls: 1...100, item: "A dented helm")],
            ),
        )
    }

    @Test
    func `Collections tell gemstones from art objects`() {
        #expect(LootTables.collections.map(\.entity) == [
            .individualTreasure,
            .treasureHoard,
            .gemstoneTable,
            .artObjectTable,
            .magicItemTable,
            .dragonHoard,
        ])
    }
}
