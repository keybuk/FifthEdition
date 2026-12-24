//
//  Item+ChargesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemChargesInItemTests {
    @Test
    func `Charges use the keys of the item`() throws {
        try testCodable(
            json: """
            {
                "name": "Wand of Doom",
                "source": "HB",
                "charges": 7
            }
            """,
            value: Item(name: "Wand of Doom", source: "HB", charges: .init(maximum: 7)),
        )
    }
}
