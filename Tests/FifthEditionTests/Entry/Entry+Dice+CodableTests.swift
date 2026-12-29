//
//  Entry+Dice+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryDiceCodableTests {
    @Test
    func `Dice entry`() throws {
        try testCodable(
            json: """
            {
                "type": "dice",
                "toRoll": [
                    {
                        "number": 2,
                        "faces": 6
                    }
                ],
                "rollable": true
            }
            """,
            value: Entry.dice(.init(toRoll: 2 * .d6, rollable: true)),
        )
    }

    @Test
    func `Dice entry without any rolls`() throws {
        try testCodable(
            json: """
            {
                "type": "dice",
                "rollable": true
            }
            """,
            value: Entry.dice(.init(rollable: true)),
        )
    }

    @Test
    func `Empty array of rolls`() throws {
        try testCodable(
            json: """
            {
                "type": "dice",
                "toRoll": []
            }
            """,
            value: Entry.dice(.init()),
            encodedJson: """
            {
                "type": "dice"
            }
            """,
        )
    }

    @Test
    func `Rolls are added together`() throws {
        try testCodable(
            json: """
            {
                "type": "dice",
                "toRoll": [
                    {
                        "number": 1,
                        "faces": 4
                    },
                    {
                        "number": 2,
                        "faces": 8
                    },
                    {
                        "number": 3,
                        "faces": 10
                    }
                ]
            }
            """,
            value: Entry.dice(.init(toRoll: .dice(.d4) + 2 * .d8 + 3 * .d10)),
        )
    }

    @Test
    func `Unused properties of a roll are ignored`() throws {
        try testCodable(
            json: """
            {
                "type": "dice",
                "toRoll": [
                    {
                        "number": 3,
                        "faces": 10,
                        "modifier": 4,
                        "hideModifier": true
                    }
                ]
            }
            """,
            value: Entry.dice(.init(toRoll: 3 * .d10)),
            encodedJson: """
            {
                "type": "dice",
                "toRoll": [
                    {
                        "number": 3,
                        "faces": 10
                    }
                ]
            }
            """,
        )
    }

    @Test
    func `Die without any faces`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Entry.self, from: Data("""
            {
                "type": "dice",
                "toRoll": [
                    {
                        "number": 1,
                        "faces": 0
                    }
                ]
            }
            """.utf8))
        }
    }

    @Test(arguments: [
        4,
        2 * .d6 + 4,
        2 * .d6 - .d4,
        .dice(.d6) * 10,
        .dice(.d20, count: 2, selection: .keepHighest(1)),
        .dice(.d6, count: .variable(.proficiencyBonus)),
    ] as [Dice])
    func `Dice that can't be encoded`(dice: Dice) {
        #expect(throws: EncodingError.self) {
            try JSONEncoder().encode(Entry.dice(.init(toRoll: dice)))
        }
    }
}
