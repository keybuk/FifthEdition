//
//  Spellcasting+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpellcastingCodableTests {
    @Test
    func `Minimal spellcasting`() throws {
        try testCodable(
            json: """
            {
                "name": "Spellcasting",
                "type": "spellcasting"
            }
            """,
            value: Spellcasting("Spellcasting"),
        )
    }

    @Test
    func `Missing type`() throws {
        let value = try JSONDecoder().decode(Spellcasting.self, from: Data("""
        {
            "name": "Spellcasting"
        }
        """.utf8))
        #expect(value == Spellcasting("Spellcasting"))
    }

    @Test
    func `Wrong type`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Spellcasting.self, from: Data("""
            {
                "name": "Spellcasting",
                "type": "entries"
            }
            """.utf8))
        }
    }

    @Test
    func `Innate spellcasting`() throws {
        try testCodable(
            json: """
            {
                "name": "Spellcasting",
                "type": "spellcasting",
                "will": [
                    "{@spell Elementalism|XPHB}",
                    "{@spell Mage Hand|XPHB}"
                ],
                "daily": {
                    "1": [
                        "{@spell Lightning Bolt|XPHB}"
                    ],
                    "2e": [
                        "{@spell Fly|XPHB}",
                        "{@spell Levitate|XPHB}"
                    ]
                },
                "ability": "wis",
                "displayAs": "action"
            }
            """,
            value: Spellcasting(
                "Spellcasting",
                will: ["{@spell Elementalism|XPHB}", "{@spell Mage Hand|XPHB}"],
                daily: [
                    1: ["{@spell Lightning Bolt|XPHB}"],
                    Spellcasting.Uses(2, each: true): ["{@spell Fly|XPHB}", "{@spell Levitate|XPHB}"],
                ],
                ability: .wisdom,
                displayAs: .action,
            ),
        )
    }

    @Test
    func `Header and footer entries`() throws {
        try testCodable(
            json: """
            {
                "name": "Spellcasting",
                "type": "spellcasting",
                "headerEntries": [
                    "The mage casts one of the following spells (spell save {@dc 13}):"
                ],
                "will": [
                    "{@spell Mage Hand|XPHB}"
                ],
                "footerEntries": [
                    "The mage casts these spells without components."
                ]
            }
            """,
            value: Spellcasting(
                "Spellcasting",
                headerEntries: ["The mage casts one of the following spells (spell save {@dc 13}):"],
                will: ["{@spell Mage Hand|XPHB}"],
                footerEntries: ["The mage casts these spells without components."],
            ),
        )
    }

    @Test
    func `Spell slots`() throws {
        try testCodable(
            json: """
            {
                "name": "Spellcasting",
                "type": "spellcasting",
                "spells": {
                    "0": {
                        "spells": [
                            "{@spell light}",
                            "{@spell sacred flame}"
                        ]
                    },
                    "1": {
                        "slots": 3,
                        "spells": [
                            "{@spell bless}"
                        ]
                    },
                    "5": {
                        "lower": 1,
                        "slots": 2,
                        "spells": [
                            "{@spell hex}"
                        ]
                    }
                },
                "ability": "wis"
            }
            """,
            value: Spellcasting(
                "Spellcasting",
                spells: [
                    0: .init(spells: ["{@spell light}", "{@spell sacred flame}"]),
                    1: .init(slots: 3, spells: ["{@spell bless}"]),
                    5: .init(lower: 1, slots: 2, spells: ["{@spell hex}"]),
                ],
                ability: .wisdom,
            ),
        )
    }

    @Test
    func `Hidden spells and lists`() throws {
        try testCodable(
            json: """
            {
                "name": "Innate Spellcasting",
                "type": "spellcasting",
                "constant": [
                    {
                        "entry": "{@spell detect magic}",
                        "hidden": true
                    }
                ],
                "will": [
                    {
                        "entry": "{@spell mage hand}",
                        "hidden": false
                    }
                ],
                "hidden": [
                    "constant"
                ]
            }
            """,
            value: Spellcasting(
                "Innate Spellcasting",
                constant: [.init("{@spell detect magic}", hidden: true)],
                will: [.init("{@spell mage hand}", hidden: false)],
                hidden: [.constant],
            ),
        )
    }

    @Test
    func `Recharge, legendary and charges`() throws {
        try testCodable(
            json: """
            {
                "name": "Spellcasting",
                "type": "spellcasting",
                "recharge": {
                    "5": [
                        "{@spell fireball}"
                    ]
                },
                "legendary": {
                    "2": [
                        "{@spell misty step}"
                    ]
                },
                "charges": {
                    "3": [
                        "{@spell lightning bolt}"
                    ]
                },
                "chargesItem": "staff of power|dmg",
                "rest": {
                    "1": [
                        "{@spell shield}"
                    ]
                },
                "restLong": {
                    "1": [
                        "{@spell sleep}"
                    ]
                },
                "weekly": {
                    "1": [
                        "{@spell scrying}"
                    ]
                },
                "monthly": {
                    "1": [
                        "{@spell commune}"
                    ]
                },
                "yearly": {
                    "1e": [
                        "{@spell wish}"
                    ]
                },
                "ritual": [
                    "{@spell find familiar}"
                ]
            }
            """,
            value: Spellcasting(
                "Spellcasting",
                ritual: ["{@spell find familiar}"],
                rest: [1: ["{@spell shield}"]],
                restLong: [1: ["{@spell sleep}"]],
                weekly: [1: ["{@spell scrying}"]],
                monthly: [1: ["{@spell commune}"]],
                yearly: [Spellcasting.Uses(1, each: true): ["{@spell wish}"]],
                charges: [3: ["{@spell lightning bolt}"]],
                recharge: [5: ["{@spell fireball}"]],
                legendary: [2: ["{@spell misty step}"]],
                chargesItem: "staff of power|dmg",
            ),
        )
    }

    @Test
    func `Source and SRD`() throws {
        try testCodable(
            json: """
            {
                "name": "Spellcasting",
                "type": "spellcasting",
                "source": "XMM",
                "page": 12,
                "id": "abc",
                "srd": true,
                "srd52": "Spellcasting",
                "basicRules": true,
                "basicRules2024": false
            }
            """,
            value: Spellcasting(
                "Spellcasting",
                source: "XMM",
                page: 12,
                id: "abc",
                inSrd: .present(true),
                inSrd52: .presentAs("Spellcasting"),
                inBasicRules: true,
                inBasicRules2024: false,
            ),
        )
    }

    @Test
    func `Invalid uses`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Spellcasting.self, from: Data("""
            {
                "name": "Spellcasting",
                "type": "spellcasting",
                "daily": {
                    "x": [ "{@spell fly}" ]
                }
            }
            """.utf8))
        }
    }

    @Test(arguments: [
        ("1", Spellcasting.Uses(1)),
        ("3e", Spellcasting.Uses(3, each: true)),
        ("12", Spellcasting.Uses(12)),
    ])
    func `Uses description`(description: String, uses: Spellcasting.Uses) {
        #expect(Spellcasting.Uses(description) == uses)
        #expect(uses.description == description)
    }

    @Test(arguments: ["", "e", "0", "-1", "1ee", "e1"])
    func `Invalid uses description`(description: String) {
        #expect(Spellcasting.Uses(description) == nil)
    }
}
