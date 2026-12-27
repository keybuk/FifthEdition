//
//  CardView.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import SwiftUI

/// View displaying a card.
///
/// A ``CardView`` view displays the name of a card, a picture of its face, and its text. A card with a suit and value
/// that its name doesn't already say has a line for them first, such as "Four of Stars" for the Abjurer.
///
/// The two editions differ only in fonts, so there is one view for both.
///
/// ## Styling
/// The card's name and headings use the active ``tint(_:)`` color, and inline markup is displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``. The `statBlock` color can be used to apply the standard coloring:
/// ```swift
/// CardView(card: card)
///     .tint(.statBlock)
/// ```
///
/// The picture is displayed by the view set by ``SwiftUICore/View/entryImage(content:)``, without which only its credit
/// is.
public struct CardView: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Card to display.
    private let card: Card

    /// Edition whose format to display the card in.
    private let edition: Edition

    /// Creates a view of a card.
    ///
    /// - Parameters:
    ///   - card: Card to display.
    ///   - edition: Edition whose format to display the card in, or `nil` for the edition inferred from the card.
    public init(card: Card, edition: Edition? = nil) {
        self.card = card
        self.edition = edition ?? card.edition
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("\(card.name)", bundle: .module)
                .contentHeading(edition: edition)

            if let face {
                EntryImage(face)
            }

            if let value = card.value, let suit = card.suit, !card.isNamedForValueAndSuit {
                Text(
                    "\(value, style: markupStyle, locale: locale) of \(suit, style: markupStyle, locale: locale)",
                    bundle: .module,
                )
                .italic()
            }

            if !card.entries.isEmpty {
                EntryView(card.entries)
                    .entryDepth(.inline)
            }
        }
        .idealHeight()
    }

    /// Picture of the front of the card, described by the name of the card unless it has a description of its own.
    private var face: Entry.Image? {
        guard var face = card.face else { return nil }
        face.altText = face.altText ?? card.name
        return face
    }
}

#Preview("Inferred (Modern)") {
    let card = Card(
        name: "Sun",
        source: "HB",
        set: "Deck of Many Things",
        entries: ["A magic item appears in your hands, along with a sunburn."],
        face: .init(href: .path("decks/sun.webp"), credit: "An Illustrator", width: 600, height: 1000),
    )

    ScrollView {
        CardView(card: card)
            .entryImage { _ in
                LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom)
            }
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let card = Card(
        name: "Abjurer",
        source: "CoS",
        reprintedAs: ["Abjurer|RHW"],
        set: "Tarokka Deck",
        suit: .stars,
        value: 4,
        entries: ["Those guided by logic and reasoning."],
        face: .init(href: .path("decks/abjurer.webp"), credit: "An Illustrator", width: 600, height: 1000),
    )

    ScrollView {
        CardView(card: card)
            .entryImage { _ in
                LinearGradient(colors: [.indigo, .black], startPoint: .top, endPoint: .bottom)
            }
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let card = Card(
        name: "Abjurer",
        source: "CoS",
        set: "Tarokka Deck",
        suit: .stars,
        value: 4,
        entries: ["Those guided by logic and reasoning."],
    )

    ScrollView {
        CardView(card: card, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let card = Card(
        name: "Abjurer",
        source: "CoS",
        set: "Tarokka Deck",
        suit: .stars,
        value: 4,
        entries: ["Those guided by logic and reasoning."],
    )

    ScrollView {
        CardView(card: card, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Named for Value and Suit") {
    let card = Card(
        name: "Ace of Wisdom",
        source: "TD",
        set: "Tarot Deck",
        suit: .wisdom,
        value: .init(1, name: "Ace"),
        entries: ["You know when not to say anything."],
    )

    ScrollView {
        CardView(card: card)
            .tint(.statBlock)
            .padding()
    }
}
