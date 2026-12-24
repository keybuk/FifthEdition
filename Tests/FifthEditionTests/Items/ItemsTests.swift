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
    func `Items and groups`() throws {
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
                ]
            }
            """,
            value: Items(item: [Item(name: "Rope", source: "PHB")], group: [Item(name: "Ropes", source: "PHB")]),
        )
    }
}
