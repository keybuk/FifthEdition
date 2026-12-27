//
//  Deck+CardReference+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct DeckCardReferenceChangeableTests {
    static let card = Deck.CardReference("Sun|Sun Deck|HB", count: 2, isReplaced: true)

    @Test
    func `Name is that of the card`() {
        var card = Self.card
        #expect(card.name == "Sun")
        card.name = "Moon"
        #expect(card == Deck.CardReference("Moon|Sun Deck|HB", count: 2, isReplaced: true))
    }

    @Test
    func `applying(_:) changes only the name of a change in the name`() throws {
        let replacement = Replacement("Sun", replacement: "Moon")
        #expect(try Self.card.applying(.replace(replacement)) == Self.card)
        #expect(try Self.card.applying(.replace(replacement, in: [.name])) ==
            Deck.CardReference("Moon|Sun Deck|HB", count: 2, isReplaced: true))
    }
}
