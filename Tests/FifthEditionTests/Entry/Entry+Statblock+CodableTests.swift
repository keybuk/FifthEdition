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
                    tag: "spell",
                    displayName: "Ball of Fire",
                    hash: "fireball_phb",
                    style: .inset,
                    slotSize: "360",
                    collapsed: true,
                )),
                Entry.statblock(.init(name: "Bane", tag: "deity", pantheon: "Faerûnian")),
                Entry.statblock(.init(tag: "itemProperty", abbreviation: "F")),
                Entry.statblock(.init(
                    name: "Champion",
                    source: "PHB",
                    prop: "subclass",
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
        #""name": "Fireball""#,
        #""tag": "spell""#,
    ])
    func `Statblock without reference throws`(properties: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Entry.self, from: Data("{\"type\": \"statblock\", \(properties)}".utf8))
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
