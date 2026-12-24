//
//  ItemType+AdditionalRules+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemTypeAdditionalRulesCodableTests {
    @Test
    func `Additional rules`() throws {
        try testCodable(
            json: """
            {
                "name": "Gaming Set",
                "source": "XGE",
                "appliesTo": "GS",
                "entries": [
                    "Play."
                ]
            }
            """,
            value: ItemType.AdditionalRules(
                name: "Gaming Set",
                source: "XGE",
                appliesTo: Sourced(.gamingSet),
                entries: ["Play."],
            ),
        )
    }
}
