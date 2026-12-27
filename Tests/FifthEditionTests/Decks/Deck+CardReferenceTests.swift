//
//  Deck+CardReferenceTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DeckCardReferenceTests {
    @Test
    func `Card from string literal`() {
        let card: Deck.CardReference = "Sun|Tarot Deck|TD"
        #expect(card == Deck.CardReference("Sun|Tarot Deck|TD", count: 1, isReplaced: false))
    }
}
