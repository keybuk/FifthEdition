//
//  Deck+CardReference+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DeckCardReferenceFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: [
        (Deck.CardReference("Sun|Deck of Many Things|DMG"), "Sun"),
        (Deck.CardReference("Sun|Deck of Many Things|DMG", isReplaced: true), "Sun"),
        (Deck.CardReference("Sun|Deck of Many Things|DMG", count: 6), "Sun ×6"),
        (Deck.CardReference("Sun|Deck of Many Things|DMG", count: 1000), "Sun ×1,000"),
    ])
    func `cardReference formats card`(card: Deck.CardReference, expected: String) {
        let formatter: Deck.CardReference.FormatStyle = .cardReference.locale(Self.locale)
        let formatted = formatter.format(card)
        #expect(formatted == expected)

        // Only the name refers to the card.
        let attributed = formatter.attributed.format(card)
        #expect(String(attributed.characters) == formatted)
        let links = attributed.runs[\.reference].filter { $0.0 != nil }
        #expect(links.map(\.0) == [.card(name: "Sun", set: "Deck of Many Things", source: "DMG")])
        #expect(links.map { String(attributed[$0.1].characters) } == ["Sun"])
    }
}
