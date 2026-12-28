//
//  DeckDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying a deck and the cards in it, with rolls that can be made.
struct DeckDetail: View {
    /// Content that the cards of the deck are looked up in.
    @Environment(Library.self) private var library

    /// Deck to display.
    private let deck: Deck

    /// Creates a view of a deck.
    /// - Parameter deck: Deck to display.
    init(deck: Deck) {
        self.deck = deck
    }

    var body: some View {
        DeckView(deck: deck, cards: library.cards.flatMap(\.contents))
            .statBlockStyle(edition: deck.edition)
    }
}

#Preview {
    ScrollView {
        DeckDetail(deck: Deck(
            name: "Deck of Many Things",
            source: "DMG",
            cards: ["Sun|Deck of Many Things|DMG", "Moon|Deck of Many Things|DMG"],
            entries: ["Usually found in a box or pouch, this deck contains a number of cards."],
        ))
        .padding()
    }
    .environment(Library())
    .environment(PopoverQueue())
}
