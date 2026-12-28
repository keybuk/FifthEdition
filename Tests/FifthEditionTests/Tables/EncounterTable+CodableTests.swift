//
//  EncounterTable+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EncounterTableCodableTests {
    @Test
    func `Encounter table with levels`() throws {
        try testCodable(
            json: """
            {
                "minlvl": 1,
                "maxlvl": 4,
                "diceExpression": "1d100",
                "table": [
                    {
                        "min": 1,
                        "max": 1,
                        "result": "1 {@creature giant owl|MM}"
                    },
                    {
                        "min": 2,
                        "max": 0,
                        "result": "{@dice 1d6 + 3} {@creature kobold|MM|kobolds}"
                    }
                ]
            }
            """,
            value: EncounterTable(
                levels: 1...4,
                dice: .dice(.d100),
                rows: [
                    .init(rolls: 1...1, encounter: "1 {@creature giant owl|MM}"),
                    .init(rolls: 2...100, encounter: "{@dice 1d6 + 3} {@creature kobold|MM|kobolds}"),
                ],
            ),
        )
    }

    @Test
    func `Encounter table with attitudes`() throws {
        try testCodable(
            json: """
            {
                "page": 7,
                "diceExpression": "1d8",
                "rollAttitude": true,
                "table": [
                    {
                        "min": 1,
                        "max": 8,
                        "result": "Bombard*",
                        "resultAttitude": "{@dice 1d12}"
                    }
                ],
                "footnotes": [
                    "Creatures marked with an asterisk (*) appear in this book."
                ]
            }
            """,
            value: EncounterTable(
                page: 7,
                dice: .dice(.d8),
                hasAttitudes: true,
                rows: [.init(rolls: 1...8, encounter: "Bombard*", attitude: "{@dice 1d12}")],
                footnotes: ["Creatures marked with an asterisk (*) appear in this book."],
            ),
        )
    }

    @Test
    func `Encounter table with captions`() throws {
        try testCodable(
            json: """
            {
                "caption": "Calimport Encounters",
                "captionPrefix": "Chaotic",
                "captionSuffix": "Undersigil",
                "table": []
            }
            """,
            value: EncounterTable(
                caption: "Calimport Encounters",
                captionPrefix: "Chaotic",
                captionSuffix: "Undersigil",
                rows: [],
            ),
        )
    }

    @Test(arguments: [
        #"{"minlvl": 1, "table": []}"#,
        #"{"maxlvl": 4, "table": []}"#,
        #"{"minlvl": 5, "maxlvl": 4, "table": []}"#,
    ])
    func `Levels that aren't a range throw`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(EncounterTable.self, from: Data(json.utf8))
        }
    }
}
