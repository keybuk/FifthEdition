//
//  Entry+Dice+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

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
                    },
                    {
                        "number": 1,
                        "faces": 4,
                        "modifier": 3,
                        "hideModifier": true
                    }
                ],
                "rollable": true
            }
            """,
            value: Entry.dice(.init(
                toRoll: [
                    .init(number: 2, faces: 6),
                    .init(number: 1, faces: 4, modifier: 3, hideModifier: true),
                ],
                rollable: true,
            )),
        )
    }
}
