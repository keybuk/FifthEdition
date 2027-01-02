//
//  Token+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Foundation
import Testing
@testable import FifthEdition

struct ArtItemCodableTests {
    @Test
    func `Art item`() throws {
        try testCodable(
            json: """
            {
                "name": "Adult Red Dragon",
                "source": "MM",
            }
            """,
            value: ArtItem(
                name: "Adult Red Dragon",
                source: "MM",
            ),
        )
    }

    @Test
    func `Art item with page`() throws {
        try testCodable(
            json: """
            {
                "name": "Acererak",
                "source": "MM",
                "page": 49
            }
            """,
            value: ArtItem(
                name: "Acererak",
                source: "MM",
                page: .number(49),
            ),
        )
    }

    @Test
    func `Art item with custom token and credit`() throws {
        try testCodable(
            json: """
            {
                "name": "Spellcaster",
                "source": "ESK",
                "tokenCredit": "Bob",
                "tokenCustom": true
            }
            """,
            value: ArtItem(
                name: "Spellcaster",
                source: "ESK",
                tokenCredit: "Bob",
                isTokenCustom: true,
            ),
        )
    }

    @Test
    func `Art item with tag`() throws {
        try testCodable(
            json: """
            {
                "name": "Myconid Adult",
                "source": "XMM",
                "tokenTags": [
                    "topDown"
                ]
            }
            """,
            value: ArtItem(
                name: "Myconid Adult",
                source: "XMM",
                tokenTags: [.topDown],
            ),
        )
    }

    @Test
    func `Art item from homebrew with an image`() throws {
        try testCodable(
            json: """
            {
                "tokenTags": [
                    "topDown"
                ],
                "tokenHref": {
                    "type": "external",
                    "url": "https://example.com/goblin.webp"
                },
                "foundryTokenScale": 1.5
            }
            """,
            value: ArtItem(
                tokenTags: [.topDown],
                tokenHref: .url(#require(URL(string: "https://example.com/goblin.webp"))),
                foundryTokenScale: 1.5,
            ),
        )
    }

    @Test
    func `Art item from homebrew with the URL of an image`() throws {
        try testCodable(
            json: """
            {
                "tokenUrl": "https://example.com/goblin.webp"
            }
            """,
            value: ArtItem(tokenHref: .url(#require(URL(string: "https://example.com/goblin.webp")))),
            encodedJson: """
            {
                "tokenHref": {
                    "type": "external",
                    "url": "https://example.com/goblin.webp"
                }
            }
            """,
        )
    }

    @Test
    func `Art item from homebrew with the token of a creature`() throws {
        try testCodable(
            json: """
            {
                "name": "Goblin (Angry)",
                "token": {
                    "name": "Goblin",
                    "source": "MM"
                }
            }
            """,
            value: ArtItem(
                name: "Goblin (Angry)",
                token: CreatureToken(name: "Goblin", source: "MM"),
            ),
        )
    }

    @Test(arguments: [
        #"{"name": "Goblin"}"#,
        #"{"tokenTags": ["topDown"]}"#,
    ])
    func `Art item without an image throws an error`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ArtItem.self, from: Data(json.utf8))
        }
    }
}

struct CreatureTokenCodableTests {
    @Test
    func token() throws {
        try testCodable(
            json: """
            {
                "name": "Adult Red Dragon",
                "source": "MM"
            }
            """,
            value: CreatureToken(
                name: "Adult Red Dragon",
                source: "MM",
            ),
        )
    }

    @Test
    func `Token with page`() throws {
        // While not in the schema, the sole use of this in the bestiary has a page reference.
        try testCodable(
            json: """
            {
                "name": "Acererak",
                "source": "MM",
                "page": 49
            }
            """,
            value: CreatureToken(
                name: "Acererak",
                source: "MM",
                page: .number(49),
            ),
        )
    }
}
