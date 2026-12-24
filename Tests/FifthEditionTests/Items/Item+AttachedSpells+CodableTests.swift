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
                "fire bolt|phb"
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
                        "jump|phb"
                    ],
                    "2": [
                        "levitate|phb"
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
                        "fabricate|phb"
                    ],
                    "3": [
                        "light|phb"
                    ]
                },
                "limited": {
                    "1": [
                        "wish|phb"
                    ]
                },
                "rest": {
                    "1e": [
                        "shield|phb"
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
                    "light|phb"
                ],
                "ritual": [
                    "identify|phb"
                ],
                "other": [
                    "wish|phb"
                ],
                "resource": {
                    "2": [
                        "fly|phb"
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
