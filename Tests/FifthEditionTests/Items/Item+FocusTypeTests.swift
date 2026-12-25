//
//  Item+FocusTypeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemFocusTypeCodableTests {
    @Test(arguments: [
        (Item.FocusType.arcane, "arcane"),
        (.druidic, "druid"),
        (.holySymbol, "holy"),
        (.init(rawValue: "SpideySense"), "SpideySense"),
    ])
    func `Types of focus`(focusType: Item.FocusType, rawValue: String) throws {
        try testCodable(
            json: """
            "\(rawValue)"
            """,
            value: focusType,
        )
    }
}
