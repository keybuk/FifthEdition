//
//  Spellcasting+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpellcastingCastingCodableTests {
    @Test
    func `init(key:in:) reads the key of each list`() {
        #expect(Spellcasting.Casting(key: "5", in: .recharge) == .recharge(5...6))
        #expect(Spellcasting.Casting(key: "3e", in: .daily) == .uses(3, each: true))
        #expect(Spellcasting.Casting(key: "1", in: .rest) == .uses(1))
        #expect(Spellcasting.Casting(key: "4", in: .spells) == .slots(level: 4...4, slots: 0))
    }

    @Test
    func `init(key:in:) is nil for a key that is not valid`() {
        #expect(Spellcasting.Casting(key: "1", in: .will) == nil)
        #expect(Spellcasting.Casting(key: "7", in: .recharge) == nil)
        #expect(Spellcasting.Casting(key: "0", in: .daily) == nil)
        #expect(Spellcasting.Casting(key: "x", in: .spells) == nil)
    }
}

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
    func `Missing type, as in a spellcasting entry a copy adds`() throws {
        #expect(try JSONDecoder().decode(Spellcasting.self, from: Data("""
        {
            "name": "Spellcasting"
        }
        """.utf8)) == Spellcasting("Spellcasting"))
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
                spells: [
                    .will: [.always: ["{@spell Elementalism|XPHB}", "{@spell Mage Hand|XPHB}"]],
                    .daily: [
                        .uses(1): ["{@spell Lightning Bolt|XPHB}"],
                        .uses(2, each: true): ["{@spell Fly|XPHB}", "{@spell Levitate|XPHB}"],
                    ],
                ],
                ability: .wisdom,
                section: .action,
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
                spells: [.will: [.always: ["{@spell Mage Hand|XPHB}"]]],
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
                    .spells: [
                        .slots(level: 0...0, slots: 0): ["{@spell light}", "{@spell sacred flame}"],
                        .slots(level: 1...1, slots: 3): ["{@spell bless}"],
                        .slots(level: 1...5, slots: 2): ["{@spell hex}"],
                    ],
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
                    "{@spell mage hand}"
                ],
                "hidden": [
                    "constant"
                ]
            }
            """,
            value: Spellcasting(
                "Innate Spellcasting",
                spells: [
                    .constant: [.always: [.init("{@spell detect magic}", isHidden: true)]],
                    .will: [.always: ["{@spell mage hand}"]],
                ],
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
                spells: [
                    .recharge: [.recharge(5...6): ["{@spell fireball}"]],
                    .legendary: [.uses(2): ["{@spell misty step}"]],
                    .charges: [.uses(3): ["{@spell lightning bolt}"]],
                    .rest: [.uses(1): ["{@spell shield}"]],
                    .longRest: [.uses(1): ["{@spell sleep}"]],
                    .weekly: [.uses(1): ["{@spell scrying}"]],
                    .monthly: [.uses(1): ["{@spell commune}"]],
                    .yearly: [.uses(1, each: true): ["{@spell wish}"]],
                    .ritual: [.always: ["{@spell find familiar}"]],
                ],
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
                inSrd: .present,
                inSrd52: .presentAs("Spellcasting"),
                inBasicRules: true,
                inBasicRules2024: false,
            ),
        )
    }

    @Test
    func `Spell that is explicitly not hidden`() throws {
        let value = try JSONDecoder().decode(Spellcasting.Spell.self, from: Data("""
        {
            "entry": "{@spell mage hand}",
            "hidden": false
        }
        """.utf8))
        #expect(value == Spellcasting.Spell("{@spell mage hand}"))
    }

    @Test
    func `Charges item without a source`() throws {
        let value = try JSONDecoder().decode(Spellcasting.self, from: Data("""
        {
            "name": "Spellcasting",
            "type": "spellcasting",
            "chargesItem": "staff of power"
        }
        """.utf8))
        #expect(value == Spellcasting("Spellcasting", chargesItem: UID("staff of power", source: "DMG")))
    }

    @Test
    func `Explicit trait section`() throws {
        let value = try JSONDecoder().decode(Spellcasting.self, from: Data("""
        {
            "name": "Spellcasting",
            "type": "spellcasting",
            "displayAs": "trait"
        }
        """.utf8))
        #expect(value == Spellcasting("Spellcasting"))
    }

    @Test
    func `Spell level without slots or spells`() throws {
        let value = try JSONDecoder().decode(Spellcasting.self, from: Data("""
        {
            "name": "Spellcasting",
            "type": "spellcasting",
            "spells": {
                "1": {}
            }
        }
        """.utf8))
        #expect(value == Spellcasting("Spellcasting", spells: [.spells: [.slots(level: 1...1, slots: 0): []]]))
    }

    @Test(arguments: ["x", "", "e", "0", "-1", "1ee", "e1"])
    func `Invalid uses`(key: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Spellcasting.self, from: Data("""
            {
                "name": "Spellcasting",
                "type": "spellcasting",
                "daily": {
                    "\(key)": [ "{@spell fly}" ]
                }
            }
            """.utf8))
        }
    }

    @Test(arguments: ["x", "0", "7", "5e"])
    func `Invalid recharge`(key: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Spellcasting.self, from: Data("""
            {
                "name": "Spellcasting",
                "type": "spellcasting",
                "recharge": {
                    "\(key)": [ "{@spell fly}" ]
                }
            }
            """.utf8))
        }
    }

    @Test(arguments: [
        ("x", "{}"),
        ("-1", "{}"),
        ("3", "{ \"lower\": 4 }"),
        ("3", "{ \"lower\": -1 }"),
    ])
    func `Invalid spell level`(key: String, level: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Spellcasting.self, from: Data("""
            {
                "name": "Spellcasting",
                "type": "spellcasting",
                "spells": {
                    "\(key)": \(level)
                }
            }
            """.utf8))
        }
    }

    @Test(arguments: [
        (Spellcasting.List.will, Spellcasting.Casting.uses(1)),
        (.daily, .always),
        (.recharge, .uses(5)),
        (.spells, .recharge(5...6)),
    ])
    func `Casting that does not belong in the list`(list: Spellcasting.List, casting: Spellcasting.Casting) {
        #expect(throws: EncodingError.self) {
            try JSONEncoder().encode(Spellcasting("Spellcasting", spells: [list: [casting: ["{@spell fly}"]]]))
        }
    }
}
