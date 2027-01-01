//
//  CharacterOptionsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct CharacterOptionsCodableTests {
    @Test
    func `Character options with options and fluff`() throws {
        try testCodable(
            json: """
            {
                "charoption": [
                    {
                        "name": "Echo Knight",
                        "source": "IDRotF",
                        "optionType": [
                            "CS"
                        ],
                        "entries": [
                            "I am not who I seem."
                        ]
                    }
                ],
                "charoptionFluff": [
                    {
                        "name": "Echo Knight",
                        "source": "IDRotF",
                        "entries": [
                            "Nor am I, said the echo."
                        ]
                    }
                ]
            }
            """,
            value: CharacterOptions(
                [
                    CharacterOption(
                        name: "Echo Knight",
                        source: "IDRotF",
                        types: [.characterSecret],
                        entries: ["I am not who I seem."],
                    ),
                ],
                fluff: [Fluff(name: "Echo Knight", source: "IDRotF", entries: ["Nor am I, said the echo."])],
            ),
        )
    }
}
