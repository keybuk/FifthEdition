//
//  CharacterOption+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct CharacterOptionCodableTests {
    @Test
    func `Character option with minimal properties`() throws {
        try testCodable(
            json: """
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
            """,
            value: CharacterOption(
                name: "Echo Knight",
                source: "IDRotF",
                types: [.characterSecret],
                entries: ["I am not who I seem."],
            ),
        )
    }

    @Test
    func `Character option with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Echo Knight",
                "entries": [
                    "I am not who I seem."
                ],
                "source": "IDRotF",
                "page": 264,
                "reprintedAs": [
                    "Echo Knight|HB"
                ],
                "optionType": [
                    "CS",
                    "SG"
                ],
                "otherSources": [
                    {
                        "source": "PL"
                    }
                ],
                "referenceSources": [
                    "DMG"
                ],
                "hasFluff": true,
                "hasFluffImages": true,
                "prerequisite": [
                    {
                        "level": 4
                    }
                ],
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true
            }
            """,
            value: CharacterOption(
                name: "Echo Knight",
                source: "IDRotF",
                page: 264,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                otherSources: [Citation("PL")],
                referenceSources: ["DMG"],
                reprintedAs: ["Echo Knight|HB"],
                types: [.characterSecret, .supernaturalGift],
                prerequisites: [Prerequisite(level: 4)],
                entries: ["I am not who I seem."],
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }
}
