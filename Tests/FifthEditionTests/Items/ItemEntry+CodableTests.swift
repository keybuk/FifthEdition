//
//  ItemEntry+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemEntryCodableTests {
    @Test
    func `Shared text`() throws {
        try testCodable(
            json: """
            {
                "name": "Ring of Resistance",
                "source": "DMG",
                "entriesTemplate": [
                    "You resist {{item.resist}} damage."
                ]
            }
            """,
            value: ItemEntry(
                name: "Ring of Resistance",
                source: "DMG",
                entries: ["You resist {{item.resist}} damage."],
            ),
        )
    }
}
