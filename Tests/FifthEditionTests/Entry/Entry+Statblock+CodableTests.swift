//
//  Entry+Statblock+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryStatblockCodableTests {
    @Test
    func `Statblock entries`() throws {
        try testCodable(
            json: """
            [
                {
                    "type": "statblock",
                    "tag": "spell",
                    "name": "Fireball",
                    "source": "PHB",
                    "displayName": "Ball of Fire",
                    "hash": "fireball_phb",
                    "style": "inset",
                    "slotSize": "360",
                    "collapsed": true
                },
                {
                    "type": "statblock",
                    "tag": "deity",
                    "name": "Bane",
                    "pantheon": "Faerûnian"
                },
                {
                    "type": "statblock",
                    "tag": "itemProperty",
                    "abbreviation": "F"
                },
                {
                    "type": "statblock",
                    "prop": "subclass",
                    "name": "Champion",
                    "shortName": "Champion",
                    "source": "PHB",
                    "className": "Fighter",
                    "classSource": "PHB"
                }
            ]
            """,
            value: [
                Entry.statblock(.init(
                    name: "Fireball",
                    source: "PHB",
                    tag: .spell,
                    displayName: "Ball of Fire",
                    hash: "fireball_phb",
                    style: .inset,
                    slotSize: .pixels360,
                    collapsed: true,
                )),
                Entry.statblock(.init(name: "Bane", tag: .deity, pantheon: "Faerûnian")),
                Entry.statblock(.init(tag: .itemProperty, abbreviation: "F")),
                Entry.statblock(.init(
                    name: "Champion",
                    source: "PHB",
                    prop: .subclass,
                    shortName: "Champion",
                    className: "Fighter",
                    classSource: "PHB",
                )),
            ],
        )
    }

    @Test(arguments: [
        #""tag": "userManual", "name": "Fireball""#,
        #""prop": "userManual", "name": "Fireball""#,
        #""tag": "creature", "prop": "userManual", "name": "Goblin""#,
        #""name": "Fireball""#,
        #""tag": "spell""#,
    ])
    func `Statblock without reference throws`(properties: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Entry.self, from: Data("{\"type\": \"statblock\", \(properties)}".utf8))
        }
    }

    @Test(arguments: [
        ("creature", .creature),
        ("legroup", .legendaryGroup),
        ("optfeature", .optionalFeature),
        ("subclassFluff", .subclassFluff),
        ("vehupgrade", .vehicleUpgrade),
    ] as [(String, Entity)])
    func `Tag is name of tag in markup`(tag: String, entity: Entity) throws {
        try testCodable(
            json: """
            {
                "type": "statblock",
                "tag": "\(tag)",
                "name": "Toaster",
                "source": "RD"
            }
            """,
            value: Entry.statblock(.init(name: "Toaster", source: "RD", tag: entity)),
        )
    }

    @Test
    func `Tag and prop together`() throws {
        try testCodable(
            json: """
            {
                "type": "statblock",
                "tag": "creature",
                "prop": "monsterFluff",
                "name": "Goblin",
                "source": "MM"
            }
            """,
            value: Entry.statblock(.init(name: "Goblin", source: "MM", tag: .creature, prop: .creatureFluff)),
        )
    }

    @Test
    func `Encoding content without a tag throws`() {
        #expect(throws: EncodingError.self) {
            try JSONEncoder().encode(Entry.statblock(.init(name: "Goblin", source: "MM", tag: .creatureTemplate)))
        }
    }

    @Test
    func `Unknown style throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Entry.self, from: Data("""
            {
                "type": "statblock",
                "tag": "spell",
                "name": "Fireball",
                "style": "sideways"
            }
            """.utf8))
        }
    }
}
