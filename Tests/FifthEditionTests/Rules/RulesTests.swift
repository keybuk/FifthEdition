//
//  RulesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Testing
@testable import FifthEdition

struct RulesCodableTests {
    @Test
    func `Rules with rules`() throws {
        try testCodable(
            json: """
            {
                "variantrule": [
                    {
                        "name": "Flanking",
                        "source": "DMG",
                        "page": 251,
                        "entries": [
                            "Flanking on hexes works similarly to how it does on squares."
                        ]
                    }
                ]
            }
            """,
            value: Rules(
                [
                    Rule(
                        name: "Flanking",
                        entries: ["Flanking on hexes works similarly to how it does on squares."],
                        source: "DMG",
                        page: 251,
                    ),
                ],
            ),
        )
    }

    @Test
    func `Rules with meta block`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "dependencies": {
                        "variantrule": [
                            "DMG"
                        ]
                    }
                },
                "variantrule": [
                    {
                        "name": "Flanking",
                        "source": "DMG",
                        "entries": [
                            "Flanking on hexes works similarly to how it does on squares."
                        ]
                    }
                ]
            }
            """,
            value: Rules(
                [
                    Rule(
                        name: "Flanking",
                        entries: ["Flanking on hexes works similarly to how it does on squares."],
                        source: "DMG",
                    ),
                ],
                meta: Meta(
                    dependencies: [.variantrule: ["DMG"]],
                ),
            ),
        )
    }

    @Test
    func `Rules from array literal`() {
        let rule = Rule(
            name: "Flanking",
            entries: ["Flanking on hexes works similarly to how it does on squares."],
            source: "DMG",
        )
        let rules: Rules = [rule]
        #expect(rules.rule == [rule])
        #expect(rules.meta == nil)
    }
}
