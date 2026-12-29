//
//  Item+AttachedSpells+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ItemAttachedSpellsCodableTests {
    @Test
    func `Spells that say nothing of their use`() throws {
        try testCodable(
            json: """
            [
                "Fire Bolt|PHB"
            ]
            """,
            value: Item.AttachedSpells(spells: [.other: ["Fire Bolt|PHB"]]),
        )
    }

    @Test
    func `Spells that use charges`() throws {
        try testCodable(
            json: """
            {
                "ability": "int",
                "charges": {
                    "1": [
                        "Jump|PHB"
                    ],
                    "2": [
                        "Levitate|PHB"
                    ]
                }
            }
            """,
            value: Item.AttachedSpells(
                ability: .intelligence,
                spells: [.charges(1): ["Jump|PHB"], .charges(2): ["Levitate|PHB"]],
            ),
        )
    }

    @Test
    func `Spells with a number of uses`() throws {
        try testCodable(
            json: """
            {
                "daily": {
                    "1e": [
                        "Fabricate|PHB"
                    ],
                    "3": [
                        "Light|PHB"
                    ]
                },
                "limited": {
                    "1": [
                        "Wish|PHB"
                    ]
                },
                "rest": {
                    "1e": [
                        "Shield|PHB"
                    ]
                }
            }
            """,
            value: Item.AttachedSpells(spells: [
                .daily(1, isEach: true): ["Fabricate|PHB"],
                .daily(3): ["Light|PHB"],
                .limited(1): ["Wish|PHB"],
                .rest(1, isEach: true): ["Shield|PHB"],
            ]),
        )
    }

    @Test
    func `Spells in other ways`() throws {
        try testCodable(
            json: """
            {
                "will": [
                    "Light|PHB"
                ],
                "ritual": [
                    "Identify|PHB"
                ],
                "other": [
                    "Wish|PHB"
                ],
                "resource": {
                    "2": [
                        "Fly|PHB"
                    ]
                },
                "resourceName": "Sparks"
            }
            """,
            value: Item.AttachedSpells(
                resourceName: "Sparks",
                spells: [
                    .atWill: ["Light|PHB"],
                    .other: ["Wish|PHB"],
                    .resource(2): ["Fly|PHB"],
                    .ritual: ["Identify|PHB"],
                ],
            ),
        )
    }

    @Test
    func `Spell without a source`() throws {
        #expect(
            try JSONDecoder().decode(Item.AttachedSpells.self, from: Data(#"["fire bolt"]"#.utf8)) ==
                Item.AttachedSpells(spells: [.other: ["Fire Bolt|PHB"]]),
        )
    }

    @Test
    func `Unknown number of uses`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Item.AttachedSpells.self, from: Data(#"{"daily": {"many": ["fly"]}}"#.utf8))
        }
    }
}
