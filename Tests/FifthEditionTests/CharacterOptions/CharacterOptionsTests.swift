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
    func `Character options with options`() throws {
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
                ]
            }
            """,
            value: [
                CharacterOption(
                    name: "Echo Knight",
                    source: "IDRotF",
                    types: [.characterSecret],
                    entries: ["I am not who I seem."],
                ),
            ] as CharacterOptions,
        )
    }
}
