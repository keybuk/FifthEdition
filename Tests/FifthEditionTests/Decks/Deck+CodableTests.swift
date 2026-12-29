//
//  Deck+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DeckCodableTests {
    @Test
    func `Deck with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Tarokka Deck",
                "source": "CoS",
                "cards": [
                    "Abjurer|Tarokka Deck|CoS"
                ]
            }
            """,
            value: Deck(name: "Tarokka Deck", source: "CoS", cards: ["Abjurer|Tarokka Deck|CoS"]),
        )
    }

    @Test
    func `Deck that is a copy`() throws {
        try testCodable(
            json: """
            {
                "name": "Stacked Deck",
                "source": "HB",
                "cards": [
                    "Abjurer|Tarokka Deck|CoS"
                ],
                "_copyOf": {
                    "name": "Tarokka Deck",
                    "source": "CoS"
                }
            }
            """,
            value: Deck(
                name: "Stacked Deck",
                source: "HB",
                copyOf: "Tarokka Deck|CoS",
                cards: ["Abjurer|Tarokka Deck|CoS"],
            ),
        )
    }

    @Test
    func `Deck with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Tarokka Deck",
                "alias": [
                    "Tarot of Barovia"
                ],
                "source": "CoS",
                "otherSources": [
                    {
                        "source": "HB"
                    }
                ],
                "referenceSources": [
                    "HB"
                ],
                "reprintedAs": [
                    "Tarokka Deck|RHW"
                ],
                "page": 11,
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true,
                "cards": [
                    "Conjurer|Tarokka Deck|CoS",
                    {
                        "uid": "Abjurer|Tarokka Deck|CoS",
                        "count": 2,
                        "replacement": true
                    },
                    "Conjurer|Tarokka Deck|CoS"
                ],
                "entries": [
                    "The cards know more than you do."
                ],
                "back": {
                    "type": "image",
                    "href": {
                        "type": "internal",
                        "path": "decks/back.webp"
                    }
                },
                "hasCardArt": true
            }
            """,
            value: Deck(
                name: "Tarokka Deck",
                alias: ["Tarot of Barovia"],
                source: "CoS",
                page: 11,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                otherSources: [Citation("HB")],
                referenceSources: ["HB"],
                reprintedAs: ["Tarokka Deck|RHW"],
                cards: [
                    "Conjurer|Tarokka Deck|CoS",
                    .init("Abjurer|Tarokka Deck|CoS", count: 2, isReplaced: true),
                    "Conjurer|Tarokka Deck|CoS",
                ],
                entries: ["The cards know more than you do."],
                back: .init(href: .path("decks/back.webp")),
                hasCardArt: true,
            ),
        )
    }

    @Test
    func `Deck without cards throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Deck.self, from: Data(#"{"name": "Tarokka Deck", "source": "CoS"}"#.utf8))
        }
    }
}
