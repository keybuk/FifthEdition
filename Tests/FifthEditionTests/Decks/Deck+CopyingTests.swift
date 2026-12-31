//
//  Deck+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DeckCopyingTests {
    static let deck = Deck(
        name: "Deck of Many Things",
        source: "DMG",
        page: 162,
        cards: ["Sun|Deck of Many Things|DMG", "Fool|Deck of Many Things|DMG"],
        entries: ["Usually found in a box or pouch."],
        hasCardArt: true,
    )

    /// Returns the decks of a file with a copy of the deck, which makes a change.
    static func decode(change: String) throws -> [Deck] {
        let json = """
        {
            "deck": [
                {
                    "name": "Deck of Fewer Things",
                    "source": "HB",
                    "_copy": {"name": "Deck of Many Things", "source": "DMG", "_mod": {\(change)}}
                }
            ]
        }
        """
        var configuration = Decks.emptyConfiguration(editions: [:])
        Decks(decks: [deck]).addParents(to: &configuration)
        return try JSONDecoder().decode(Decks.self, from: Data(json.utf8), configuration: configuration).decks
    }

    @Test
    func `Copy takes what it leaves out and changes its entries`() throws {
        let change = #""entries": {"mode": "appendArr", "items": "This one has a hole in it."}"#
        #expect(try Self.decode(change: change) == [
            Deck(
                name: "Deck of Fewer Things",
                source: "HB",
                copyOf: Self.deck.uid,
                cards: Self.deck.cards,
                entries: ["Usually found in a box or pouch.", "This one has a hole in it."],
                hasCardArt: true,
            ),
        ])
    }

    @Test(arguments: [
        (
            #""cards": {"mode": "appendArr", "items": [{"uid": "Beast|Deck of Many More Things|BMT", "count": 2}]}"#,
            Self.deck.cards + [.init("Beast|Deck of Many More Things|BMT", count: 2)],
        ),
        (
            #""cards": {"mode": "replaceArr", "replace": "Fool", "items": "Jester|Deck of Many Things|DMG"}"#,
            ["Sun|Deck of Many Things|DMG", "Jester|Deck of Many Things|DMG"],
        ),
        (
            #""cards": {"mode": "removeArr", "names": "Fool"}"#,
            ["Sun|Deck of Many Things|DMG"],
        ),
    ])
    func `Copy changes its cards`(change: String, expected: [Deck.CardReference]) throws {
        #expect(try Self.decode(change: change).map(\.cards) == [expected])
    }

    @Test
    func `Copy of a deck in another file needs its parent`() throws {
        let json = #"""
        {"deck": [{"name": "Deck", "source": "HB", "_copy": {"name": "Deck of Many Things", "source": "DMG"}}]}
        """#
        let data = Data(json.utf8)
        #expect(try JSONDecoder().decode(Decks.self, from: data).decks == [])
        #expect(throws: UnresolvedCopiesError([.deck: ["Deck of Many Things|DMG"]])) {
            try JSONDecoder().decode(Decks.self, from: data, configuration: Decks.emptyConfiguration(editions: [:]))
        }
    }
}
