//
//  Card+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CardCopyingTests {
    static let sun = Card(
        name: "Sun",
        source: "DMG",
        page: 164,
        set: "Deck of Many Things",
        suit: .stars,
        value: .init(1, name: "Ace"),
        entries: ["You gain a wondrous item."],
    )

    static let tarot = Card(name: "Sun", source: "DMG", set: "Tarot Deck", entries: ["You gain a tan."])

    /// Returns the cards of a file with a copy of the Sun, which writes some properties of its own.
    static func decode(copy properties: String) throws -> [Card] {
        let json = """
        {
            "deck": [],
            "card": [
                {
                    "name": "Sunburn",
                    "source": "HB",
                    \(properties)
                    "_copy": {
                        "name": "Sun",
                        "set": "Deck of Many Things",
                        "source": "DMG",
                        "_mod": {
                            "entries": {"mode": "appendArr", "items": "It itches."}
                        }
                    }
                }
            ]
        }
        """
        var configuration = Decks.emptyConfiguration(editions: [:])
        Decks(cards: [tarot, sun]).addParents(to: &configuration)
        return try JSONDecoder().decode(Decks.self, from: Data(json.utf8), configuration: configuration).cards
    }

    @Test
    func `Copy takes what it leaves out and changes its entries`() throws {
        #expect(try Self.decode(copy: "") == [
            Card(
                name: "Sunburn",
                source: "HB",
                copyOf: Self.sun.identifier,
                set: "Deck of Many Things",
                suit: .stars,
                value: .init(1, name: "Ace"),
                entries: ["You gain a wondrous item.", "It itches."],
            ),
        ])
    }

    @Test(arguments: [
        (#""valueName": "One","#, Card.Value(1, name: "One")),
        (#""value": 2,"#, Card.Value(2, name: "Ace")),
        (#""value": 2, "valueName": "Two","#, Card.Value(2, name: "Two")),
    ])
    func `Copy takes the part of the value that it leaves out`(properties: String, expected: Card.Value) throws {
        #expect(try Self.decode(copy: properties).map(\.value) == [expected])
    }

    @Test
    func `Copy of a card in another file needs its parent`() throws {
        let json = #"""
        {
            "card": [
                {"name": "Sun", "source": "HB", "_copy": {"name": "Sun", "set": "Tarot Deck", "source": "DMG"}}
            ]
        }
        """#
        let data = Data(json.utf8)
        #expect(try JSONDecoder().decode(Decks.self, from: data).cards == [])

        // The card of another set is not the parent.
        var configuration = Decks.emptyConfiguration(editions: [:])
        Decks(cards: [Self.sun]).addParents(to: &configuration)
        #expect(throws: UnresolvedCopiesError([.card: ["Sun|DMG"]])) {
            try JSONDecoder().decode(Decks.self, from: data, configuration: configuration)
        }

        Decks(cards: [Self.tarot]).addParents(to: &configuration)
        let cards = try JSONDecoder().decode(Decks.self, from: data, configuration: configuration).cards
        #expect(cards.map(\.entries) == [Self.tarot.entries])
        #expect(cards.map(\.set) == [Self.tarot.set])
    }
}
