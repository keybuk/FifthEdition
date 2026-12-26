//
//  SensesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Testing
@testable import FifthEdition

struct SensesCodableTests {
    @Test
    func `Senses with rules`() throws {
        try testCodable(
            json: """
            {
                "sense": [
                    {
                        "name": "Blindsight",
                        "source": "PHB",
                        "page": 183,
                        "entries": [
                            "A creature with blindsight can perceive its surroundings without relying on sight."
                        ]
                    }
                ]
            }
            """,
            value: Senses(
                [
                    Sense.Rules(
                        name: "Blindsight",
                        source: "PHB",
                        page: 183,
                        entries: ["A creature with blindsight can perceive its surroundings without relying on sight."],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Senses with meta block`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "dependencies": {
                        "sense": [
                            "PHB"
                        ]
                    }
                },
                "sense": [
                    {
                        "name": "Blindsight",
                        "source": "PHB",
                        "entries": [
                            "A creature with blindsight can perceive its surroundings without relying on sight."
                        ]
                    }
                ]
            }
            """,
            value: Senses(
                [
                    Sense.Rules(
                        name: "Blindsight",
                        source: "PHB",
                        entries: ["A creature with blindsight can perceive its surroundings without relying on sight."],
                    ),
                ],
                meta: Meta(
                    dependencies: [.sense: ["PHB"]],
                ),
            ),
        )
    }

    @Test
    func `Senses from array literal`() {
        let rules = Sense.Rules(
            name: "Blindsight",
            source: "PHB",
            entries: ["A creature with blindsight can perceive its surroundings without relying on sight."],
        )
        let senses: Senses = [rules]
        #expect(senses.senses == [rules])
        #expect(senses.meta == nil)
    }
}
