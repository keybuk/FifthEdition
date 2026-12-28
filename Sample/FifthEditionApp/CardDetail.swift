//
//  CardDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the picture and text of a card, with rolls that can be made.
struct CardDetail: View {
    /// Card to display.
    private let card: Card

    /// Creates a view of a card.
    /// - Parameter card: Card to display.
    init(card: Card) {
        self.card = card
    }

    var body: some View {
        CardView(card: card)
            .statBlockStyle(edition: card.edition)
    }
}

#Preview {
    ScrollView {
        CardDetail(card: Card(
            name: "Sun",
            source: "DMG",
            set: "Deck of Many Things",
            entries: ["You gain 50,000 XP, and a wondrous item appears in your hands."],
        ))
        .padding()
    }
    .environment(PopoverQueue())
}
