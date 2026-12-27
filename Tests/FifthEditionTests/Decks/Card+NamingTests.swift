//
//  Card+NamingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct CardNamingTests {
    static let expectedValues: [(String, Card.Value?, Card.Suit?, Bool)] = [
        ("Ace of Swords", .init(1, name: "ace"), .swords, true),
        ("four of swords", 4, .swords, true),
        ("Five of Swords", 4, .swords, false),
        ("Four of Stars", 4, .swords, false),
        ("Abjurer", 4, .stars, false),
        ("Ace of Swords", nil, .swords, false),
        ("Ace of Swords", 1, nil, false),
    ]

    @Test(arguments: expectedValues)
    func `isNamedForValueAndSuit compares the name`(
        name: String,
        value: Card.Value?,
        suit: Card.Suit?,
        expected: Bool,
    ) {
        let card = Card(name: name, source: "HB", set: "Deck", suit: suit, value: value)
        #expect(card.isNamedForValueAndSuit == expected)
    }
}
