//
//  Item+Content+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemContentCodableTests {
    @Test
    func `Several of an item`() throws {
        try testCodable(
            json: """
            {
                "item": "arrow|phb",
                "quantity": 20
            }
            """,
            value: Item.Content(.item("Arrow|PHB"), quantity: 20),
        )
    }

    @Test
    func `Special things`() throws {
        try testCodable(
            json: """
            {
                "special": "wooden stake",
                "quantity": 3
            }
            """,
            value: Item.Content(.special("wooden stake"), quantity: 3),
        )
    }

    @Test
    func `Single item`() throws {
        try testCodable(json: "\"backpack|phb\"", value: Item.Content(.item("Backpack|PHB")))
    }
}
