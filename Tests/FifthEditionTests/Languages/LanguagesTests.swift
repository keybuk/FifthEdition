//
//  LanguagesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Testing
@testable import FifthEdition

struct LanguagesCodableTests {
    @Test
    func `Languages with rules`() throws {
        try testCodable(
            json: """
            {
                "language": [
                    {
                        "name": "Draconic",
                        "source": "PHB",
                        "page": 123,
                        "script": "Draconic"
                    }
                ]
            }
            """,
            value: Languages(
                [
                    Language.Rules(
                        name: "Draconic",
                        source: "PHB",
                        page: 123,
                        script: Script("Draconic"),
                    ),
                ],
            ),
        )
    }

    @Test
    func `Languages with scripts`() throws {
        try testCodable(
            json: """
            {
                "language": [
                    {
                        "name": "Draconic",
                        "source": "PHB",
                        "script": "Draconic"
                    }
                ],
                "languageScript": [
                    {
                        "name": "Draconic",
                        "source": "PHB",
                        "fonts": [
                            "fonts/languages/PHB/Draconic/Iokharic.otf"
                        ]
                    }
                ]
            }
            """,
            value: Languages(
                [
                    Language.Rules(
                        name: "Draconic",
                        source: "PHB",
                        script: Script("Draconic"),
                    ),
                ],
                scripts: [
                    Script.Rules(
                        name: "Draconic",
                        source: "PHB",
                        fonts: ["fonts/languages/PHB/Draconic/Iokharic.otf"],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Languages with fluff`() throws {
        try testCodable(
            json: """
            {
                "language": [
                    {
                        "name": "Draconic",
                        "source": "PHB"
                    }
                ],
                "languageFluff": [
                    {
                        "name": "Draconic",
                        "source": "PHB",
                        "entries": [
                            "It sounds harsh, but the dragons don't mind."
                        ]
                    }
                ]
            }
            """,
            value: Languages(
                [Language.Rules(name: "Draconic", source: "PHB")],
                fluff: [
                    Fluff(name: "Draconic", source: "PHB", entries: ["It sounds harsh, but the dragons don't mind."]),
                ],
            ),
        )
    }

    @Test
    func `Languages with meta block`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "dependencies": {
                        "language": [
                            "PHB"
                        ]
                    }
                },
                "language": [
                    {
                        "name": "Draconic",
                        "source": "PHB"
                    }
                ]
            }
            """,
            value: Languages(
                [
                    Language.Rules(
                        name: "Draconic",
                        source: "PHB",
                    ),
                ],
                meta: Meta(
                    dependencies: [.language: ["PHB"]],
                ),
            ),
        )
    }

    @Test
    func `Languages from array literal`() {
        let rules = Language.Rules(
            name: "Draconic",
            source: "PHB",
        )
        let languages: Languages = [rules]
        #expect(languages.languages == [rules])
        #expect(languages.scripts == [])
        #expect(languages.meta == nil)
    }
}
