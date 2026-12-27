//
//  Card+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CardCodableTests {
    @Test
    func `Card with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Sun",
                "source": "DMG",
                "set": "Deck of Many Things"
            }
            """,
            value: Card(name: "Sun", source: "DMG", set: "Deck of Many Things"),
        )
    }

    @Test
    func `Card with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Ace of Wisdom",
                "alias": [
                    "Ace of Owls"
                ],
                "source": "TD",
                "otherSources": [
                    {
                        "source": "HB"
                    }
                ],
                "referenceSources": [
                    "HB"
                ],
                "reprintedAs": [
                    "Ace of Wisdom|HB"
                ],
                "set": "Tarot Deck",
                "page": 3,
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true,
                "entries": [
                    "You know when not to say anything."
                ],
                "face": {
                    "type": "image",
                    "href": {
                        "type": "internal",
                        "path": "decks/ace.webp"
                    },
                    "credit": "An Illustrator",
                    "width": 600,
                    "height": 1000
                },
                "back": {
                    "type": "image",
                    "href": {
                        "type": "internal",
                        "path": "decks/back.webp"
                    }
                }
            }
            """,
            value: Card(
                name: "Ace of Wisdom",
                alias: ["Ace of Owls"],
                source: "TD",
                page: 3,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                otherSources: [Citation("HB")],
                referenceSources: ["HB"],
                reprintedAs: ["Ace of Wisdom|HB"],
                set: "Tarot Deck",
                entries: ["You know when not to say anything."],
                face: .init(href: .path("decks/ace.webp"), credit: "An Illustrator", width: 600, height: 1000),
                back: .init(href: .path("decks/back.webp")),
            ),
        )
    }

    @Test
    func `Card without a set throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Card.self, from: Data(#"{"name": "Sun", "source": "DMG"}"#.utf8))
        }
    }
}
