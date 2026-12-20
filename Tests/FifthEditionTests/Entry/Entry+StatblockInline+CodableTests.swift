//
//  Entry+StatblockInline+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Testing
@testable import FifthEdition

struct EntryStatblockInlineCodableTests {
    @Test
    func `Inline creature statblock entry`() throws {
        try testCodable(
            json: """
            {
                "type": "statblockInline",
                "statblockType": "monster",
                "dependencies": ["XDMG"],
                "statblockData": {
                    "name": "Gremlin",
                    "source": "XDMG",
                    "size": ["S"],
                    "type": "monstrosity"
                },
                "style": "inset",
                "collapsed": true
            }
            """,
            value: Entry.statblockInline(.init(
                .creature(Creature(
                    name: "Gremlin",
                    source: "XDMG",
                    size: [.small],
                    type: [.monstrosity],
                )),
                dependencies: ["XDMG"],
                style: "inset",
                collapsed: true,
            )),
        )
    }

    @Test
    func `Inline statblock entry of other type`() throws {
        try testCodable(
            json: """
            {
                "type": "statblockInline",
                "statblockType": "item",
                "statblockData": {
                    "name": "Bag of Holding",
                    "source": "DMG"
                },
                "style": "inset"
            }
            """,
            value: Entry.statblockInline(.init(.other("item"), style: "inset")),
            encodedJson: """
            {
                "type": "statblockInline",
                "statblockType": "item",
                "style": "inset"
            }
            """,
        )
    }
}
