//
//  ItemsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemsCodableTests {
    @Test
    func `Items, groups and fluff`() throws {
        try testCodable(
            json: """
            {
                "item": [
                    {
                        "name": "Rope",
                        "source": "PHB"
                    }
                ],
                "itemGroup": [
                    {
                        "name": "Ropes",
                        "source": "PHB"
                    }
                ],
                "itemFluff": [
                    {
                        "name": "Rope",
                        "source": "PHB",
                        "entries": [
                            "Never leave home without it."
                        ]
                    }
                ]
            }
            """,
            value: Items(
                items: [Item(name: "Rope", source: "PHB")],
                groups: [Item(name: "Ropes", source: "PHB")],
                fluff: [Fluff(name: "Rope", source: "PHB", entries: ["Never leave home without it."])],
            ),
        )
    }
}
