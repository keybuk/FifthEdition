//
//  BestiaryTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/3/26.
//

import Testing
@testable import FifthEdition

struct BestiaryCodableTests {
    @Test
    func `Bestiary with creatures and fluff`() throws {
        try testCodable(
            json: """
            {
                "monster": [
                    {
                        "name": "Amber Golem",
                        "source": "CoS",
                        "type": "construct",
                        "page": 186,
                    },
                    {
                        "name": "Anastrasya Karelova",
                        "source": "CoS",
                        "type": "undead",
                        "page": 93,
                        "isNpc": true,
                        "isNamedCreature": true,
                    }
                ],
                "monsterFluff": [
                    {
                        "name": "Amber Golem",
                        "source": "CoS",
                        "entries": [
                            "It doesn't like visitors."
                        ]
                    }
                ]
            }
            """,
            value: Bestiary(
                [
                    Creature(
                        name: "Amber Golem",
                        source: "CoS",
                        page: .number(186),
                        type: [.construct],
                    ),
                    Creature(
                        name: "Anastrasya Karelova",
                        isNamedCreature: true,
                        isNPC: true,
                        source: "CoS",
                        page: .number(93),
                        type: [.undead],
                    ),
                ],
                fluff: [Fluff(name: "Amber Golem", source: "CoS", entries: ["It doesn't like visitors."])],
            ),
        )
    }

    @Test
    func `Bestiary with meta block`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "dependencies": {
                        "monster": [
                            "MM",
                            "VRGR"
                        ]
                    },
                    "otherSources": {
                        "monster": {
                            "MM": "CoS",
                            "VRGR": "CoS"
                        }
                    }
                },
                "monster": [
                    {
                        "name": "Amber Golem",
                        "source": "CoS",
                        "type": "construct",
                        "page": 186,
                    }
                ],
                "monsterFluff": []
            }
            """,
            value: Bestiary(
                [
                    Creature(
                        name: "Amber Golem",
                        source: "CoS",
                        page: .number(186),
                        type: [.construct],
                    ),
                ],
                meta: Meta(
                    dependencies: [.creature: ["MM", "VRGR"]],
                    otherSources: [.creature: ["MM": "CoS", "VRGR": "CoS"]],
                ),
            ),
        )
    }

    @Test
    func `Bestiary from array literal`() {
        let bestiary: Bestiary = [
            Creature(name: "Amber Golem", source: "CoS"),
        ]
        #expect(bestiary.creatures == [Creature(name: "Amber Golem", source: "CoS")])
        #expect(bestiary.meta == nil)
    }
}
