//
//  ItemType+Rules+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemTypeRulesCodableTests {
    @Test
    func `Rules with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Tool",
                "abbreviation": "T",
                "source": "PHB",
                "page": 147,
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true,
                "reprintedAs": [
                    "2H|XPHB"
                ],
                "entries": [
                    "Use it."
                ]
            }
            """,
            value: ItemType.Rules(
                name: "Tool",
                source: "PHB",
                page: 147,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                reprintedAs: ["2H|XPHB"],
                type: .tool,
                entries: ["Use it."],
            ),
        )
    }

    @Test
    func `Rules that share the text of another type`() throws {
        try testCodable(
            json: """
            {
                "name": "Vehicle (Air)",
                "abbreviation": "AIR",
                "source": "XPHB",
                "_copy": {
                    "abbreviation": "SHP",
                    "source": "XPHB"
                }
            }
            """,
            value: ItemType.Rules(
                name: "Vehicle (Air)",
                source: "XPHB",
                type: .airVehicle,
                copyOf: Sourced(.waterVehicle, source: "XPHB"),
            ),
        )
    }
}
