//
//  ItemMastery+Rules+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemMasteryRulesCodableTests {
    @Test
    func `Rules with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Sap",
                "source": "XPHB",
                "page": 147,
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true,
                "reprintedAs": [
                    "2H|XPHB"
                ],
                "entries": [
                    "Hit it."
                ]
            }
            """,
            value: ItemMastery.Rules(
                name: "Sap",
                source: "XPHB",
                page: 147,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                reprintedAs: ["2H|XPHB"],
                entries: ["Hit it."],
            ),
        )
    }
}
