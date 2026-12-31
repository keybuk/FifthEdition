//
//  DecksTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DecksCodableTests {
    @Test
    func `Decks with decks and cards`() throws {
        try testCodable(
            json: """
            {
                "deck": [
                    {
                        "name": "Tarokka Deck",
                        "source": "CoS",
                        "cards": [
                            "Abjurer|Tarokka Deck|CoS"
                        ]
                    }
                ],
                "card": [
                    {
                        "name": "Abjurer",
                        "source": "CoS",
                        "set": "Tarokka Deck"
                    }
                ]
            }
            """,
            value: Decks(
                decks: [Deck(name: "Tarokka Deck", source: "CoS", cards: ["Abjurer|Tarokka Deck|CoS"])],
                cards: [Card(name: "Abjurer", source: "CoS", set: "Tarokka Deck")],
            ),
        )
    }

    @Test
    func `Missing parents of decks and cards are reported together`() {
        let json = #"""
        {
            "deck": [{"name": "Deck", "source": "HB", "_copy": {"name": "Tarokka Deck", "source": "CoS"}}],
            "card": [
                {"name": "Card", "source": "HB", "_copy": {"name": "Abjurer", "set": "Tarokka Deck", "source": "CoS"}}
            ]
        }
        """#
        #expect(throws: UnresolvedCopiesError([.deck: ["Tarokka Deck|CoS"], .card: ["Abjurer|CoS"]])) {
            try JSONDecoder().decode(
                Decks.self,
                from: Data(json.utf8),
                configuration: Decks.emptyConfiguration(editions: [:]),
            )
        }
    }
}
