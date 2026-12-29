//
//  Entry+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryCodableTests {
    @Test
    func `String entry`() throws {
        try testCodable(
            json: """
            "The {@creature goblin} attacks."
            """,
            value: Entry.string("The {@creature goblin} attacks."),
        )
    }

    @Test
    func `Integer entry`() throws {
        try testCodable(
            json: """
            42
            """,
            value: Entry.integer(42),
        )
    }

    @Test
    func `Reference entries`() throws {
        try testCodable(
            json: """
            [
                {
                    "type": "refClassFeature",
                    "classFeature": "Rage|Barbarian||1"
                },
                {
                    "type": "refSubclassFeature",
                    "subclassFeature": "Frenzy|Barbarian||Berserker||3"
                },
                {
                    "type": "refOptionalfeature",
                    "optionalfeature": "agonizing blast|phb",
                    "name": "Blast",
                    "preserve": {
                        "prerequisite": true,
                        "consumes": true
                    }
                },
                {
                    "type": "refFeat",
                    "feat": "alert|xphb",
                    "name": "Alert"
                }
            ]
            """,
            value: [
                Entry.refClassFeature(.init("Rage|Barbarian||1")),
                Entry.refSubclassFeature(.init("Frenzy|Barbarian||Berserker||3")),
                Entry.refOptionalFeature(.init(
                    "Agonizing Blast|PHB",
                    name: "Blast",
                    preserve: .init(prerequisite: true, consumes: true),
                )),
                Entry.refFeat(.init("Alert|XPHB", name: "Alert")),
            ],
        )
    }

    @Test
    func `Reference entries without a source are from the Player's Handbook`() throws {
        try testCodable(
            json: """
            [
                {
                    "type": "refOptionalfeature",
                    "optionalfeature": "Agonizing Blast"
                },
                {
                    "type": "refFeat",
                    "feat": "Alert"
                }
            ]
            """,
            value: [
                Entry.refOptionalFeature(.init("Agonizing Blast|PHB")),
                Entry.refFeat(.init("Alert|PHB")),
            ],
            encodedJson: """
            [
                {
                    "type": "refOptionalfeature",
                    "optionalfeature": "agonizing blast|phb"
                },
                {
                    "type": "refFeat",
                    "feat": "alert|phb"
                }
            ]
            """,
        )
    }

    @Test
    func `Horizontal rule entry`() throws {
        try testCodable(
            json: """
            {
                "type": "hr"
            }
            """,
            value: Entry.hr,
        )
    }

    @Test
    func `Spellcasting entry`() throws {
        try testCodable(
            json: """
            {
                "type": "spellcasting",
                "name": "Spellcasting",
                "will": [
                    "{@spell Mage Hand|XPHB}"
                ]
            }
            """,
            value: Entry.spellcasting(Spellcasting(
                "Spellcasting",
                spells: [.will: [.always: ["{@spell Mage Hand|XPHB}"]]],
            )),
        )
    }

    @Test
    func `Encoded entry includes type`() throws {
        let entry = Entry.list(.init(items: [.item(.init(name: "Named", entry: "Text."))]))
        let encoded = try JSONSerialization.jsonObject(with: JSONEncoder().encode(entry)) as? NSDictionary
        let expected: [String: Any] = [
            "type": "list",
            "items": [
                [
                    "type": "item",
                    "name": "Named",
                    "entry": "Text.",
                ],
            ],
        ]
        #expect(encoded == expected as NSDictionary)
    }

    @Test
    func `Equal entries hash equally`() {
        let entry = Entry.entries(.init(name: "Name", entries: ["Text.", .list(.init(items: [1, 2]))]))
        let same = Entry.entries(.init(name: "Name", entries: ["Text.", .list(.init(items: [1, 2]))]))
        let different = Entry.section(.init(name: "Name", entries: ["Text.", .list(.init(items: [1, 2]))]))

        #expect(entry.hashValue == same.hashValue)
        #expect(Set([entry, same, different]).count == 2)
    }

    @Test(arguments: [
        "section",
        "entries",
        "inline",
        "inlineBlock",
        "inset",
        "insetReadaloud",
        "variant",
        "variantInner",
        "variantSub",
        "actions",
        "quote",
        "options",
    ])
    func `Missing entries`(type: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Entry.self, from: Data("""
            {
                "type": "\(type)",
                "name": "Name"
            }
            """.utf8))
        }
    }

    @Test(arguments: [
        "table",
        "tableGroup",
        "row",
        "list",
        "bonus",
        "bonusSpeed",
        "abilityDc",
        "abilityAttackMod",
        "abilityGeneric",
        "link",
        "itemSpell",
        "image",
        "gallery",
        "attack",
        "statblockInline",
        "refClassFeature",
        "refSubclassFeature",
        "refOptionalfeature",
        "refFeat",
        "flowchart",
        "ingredient",
    ])
    func `Missing required property`(type: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Entry.self, from: Data("""
            {
                "type": "\(type)",
                "name": "Name"
            }
            """.utf8))
        }
    }

    @Test
    func `Missing type is a block of entries`() throws {
        #expect(try JSONDecoder().decode(Entry.self, from: Data("""
        {
            "name": "Name",
            "entries": ["Text."]
        }
        """.utf8)) == .entries(.init(name: "Name", entries: ["Text."])))
    }

    @Test
    func `Missing type and entries`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Entry.self, from: Data(#"{"name": "Name"}"#.utf8))
        }
    }

    @Test
    func `Unknown entry type`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Entry.self, from: Data("""
            {
                "type": "dataSpell",
                "name": "Animate Magic"
            }
            """.utf8))
        }
    }

    @Test
    func `Type of entry`() {
        #expect(Entry.string("Text.").type == nil)
        #expect(Entry.integer(1).type == nil)
        #expect(Entry.hr.type == .hr)
        #expect(Entry.tableRow(.init(row: [])).type == .tableRow)
    }
}
