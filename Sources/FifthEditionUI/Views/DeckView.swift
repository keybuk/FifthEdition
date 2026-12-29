//
//  DeckView.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import SwiftUI

/// View displaying a deck of cards.
///
/// A ``DeckView`` view displays the name and description of a deck, followed by its cards in columns. A deck only
/// identifies its cards, so pass those it has to display a picture of each. A card that isn't passed, or that doesn't
/// have a picture, has only its name.
///
/// ```swift
/// DeckView(deck: deck, cards: decks.cards)
/// ```
///
/// The name and picture of each card are links to it, which are opened by the action set by
/// ``SwiftUICore/View/onOpenReference(perform:)-(_)->_``.
///
/// The two editions differ only in fonts, so there is one view for both.
///
/// ## Styling
/// The deck's name and headings use the active ``tint(_:)`` color, and inline markup is displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``. The `statBlock` color can be used to apply the standard coloring:
/// ```swift
/// DeckView(deck: deck, cards: decks.cards)
///     .tint(.statBlock)
/// ```
///
/// The pictures are displayed by the view set by ``SwiftUICore/View/entryImage(content:)``, without which only the
/// names of the cards are.
public struct DeckView: View {
    /// Provider of the view displaying the pictures.
    @Environment(\.entryImage) private var entryImage

    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Action that opens the link of a card.
    @Environment(\.openURL) private var openURL

    /// Deck to display.
    private let deck: Deck

    /// Cards to display pictures of, by identifier.
    private let cards: [Card.Identifier: Card]

    /// Edition whose format to display the deck in.
    private let edition: Edition

    /// Creates a view of a deck.
    ///
    /// - Parameters:
    ///   - deck: Deck to display.
    ///   - cards: Cards to display pictures of, which may include those of other decks.
    ///   - edition: Edition whose format to display the deck in, or `nil` for the edition inferred from the deck.
    public init(deck: Deck, cards: [Card] = [], edition: Edition? = nil) {
        self.deck = deck
        let identifiers = Set(deck.cards.map(\.identifier))
        self.cards = Dictionary(
            cards.filter { identifiers.contains($0.identifier) }.map { ($0.identifier, $0) },
            uniquingKeysWith: { first, _ in first },
        )
        self.edition = edition ?? deck.edition
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("\(deck.name)", bundle: .module)
                .contentHeading(edition: edition)

            if !deck.entries.isEmpty {
                EntryView(deck.entries)
                    .entryDepth(.inline)
            }

            Text("Cards", bundle: .module)
                .font(.title3)
                .foregroundStyle(.tint)

            LazyVGrid(
                columns: [GridItem(.adaptive(minimum: 120), spacing: 12, alignment: .topLeading)],
                alignment: .leading,
                spacing: 12,
            ) {
                ForEach(deck.cards.indices, id: \.self) { index in
                    cell(for: deck.cards[index])
                }
            }
        }
        .idealHeight()
    }

    /// Returns the view for a card, with a picture when there is one.
    /// - Parameter reference: Card of the deck.
    /// - Returns: View displaying the picture and name of the card.
    private func cell(for reference: Deck.CardReference) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            if entryImage != nil, let face = face(for: reference) {
                Button {
                    open(reference)
                } label: {
                    EntryImage(face)
                        // The app's view of the picture may have an action of its own, which this covers.
                        .overlay { Color.clear.contentShape(.rect) }
                }
                .buttonStyle(.plain)
                // The name below the picture already describes it, and is a link to the same card.
                .accessibilityHidden(true)
            }

            Text("\(reference, style: markupStyle, locale: locale)", bundle: .module)
        }
    }

    /// Returns the picture of the front of a card, without the title and credit that are displayed with the card
    /// itself.
    /// - Parameter reference: Card of the deck.
    /// - Returns: The picture, or `nil` when there is none.
    private func face(for reference: Deck.CardReference) -> Entry.Image? {
        guard var face = cards[reference.identifier]?.face else { return nil }
        face.title = nil
        face.credit = nil
        return face
    }

    /// Opens a card, as a tap on the link of its name does.
    /// - Parameter reference: Card of the deck.
    private func open(_ reference: Deck.CardReference) {
        let identifier = reference.identifier
        let card = MarkupReference.card(name: identifier.name, set: identifier.set, source: identifier.source)
        guard let url = card.url else { return }

        openURL(url)
    }
}

#Preview("Inferred (Modern)") {
    let sun = Card(
        name: "Sun",
        source: "HB",
        set: "Deck of Several Things",
        face: .init(href: .path("decks/sun.webp"), width: 600, height: 1000),
    )
    let moon = Card(
        name: "Moon",
        source: "HB",
        set: "Deck of Several Things",
        face: .init(href: .path("decks/moon.webp"), width: 600, height: 1000),
    )
    let deck = Deck(
        name: "Deck of Several Things",
        source: "HB",
        cards: [
            .init(sun.identifier, isReplaced: true),
            .init(moon.identifier, count: 2),
            "Fool|Deck of Several Things|HB",
        ],
        entries: ["Usually found in a box, and best left there."],
    )

    ScrollView {
        DeckView(deck: deck, cards: [sun, moon])
            .entryImage { image in
                LinearGradient(
                    colors: image == sun.face ? [.yellow, .orange] : [.gray, .indigo],
                    startPoint: .top,
                    endPoint: .bottom,
                )
            }
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let deck = Deck(
        name: "Deck of Several Things",
        source: "HB",
        reprintedAs: ["Deck of Several Things|HB2"],
        cards: ["Sun|Deck of Several Things|HB", "Moon|Deck of Several Things|HB"],
        entries: ["Usually found in a box, and best left there."],
    )

    ScrollView {
        DeckView(deck: deck)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let deck = Deck(
        name: "Deck of Several Things",
        source: "HB",
        reprintedAs: ["Deck of Several Things|HB2"],
        cards: ["Sun|Deck of Several Things|HB", "Moon|Deck of Several Things|HB"],
        entries: ["Usually found in a box, and best left there."],
    )

    ScrollView {
        DeckView(deck: deck, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let deck = Deck(
        name: "Deck of Several Things",
        source: "HB",
        cards: ["Sun|Deck of Several Things|HB", "Moon|Deck of Several Things|HB"],
        entries: ["Usually found in a box, and best left there."],
    )

    ScrollView {
        DeckView(deck: deck, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("With References") {
    @Previewable @State var opened: MarkupReference?

    let sun = Card(
        name: "Sun",
        source: "HB",
        set: "Deck of Several Things",
        face: .init(href: .path("decks/sun.webp"), width: 600, height: 1000),
    )
    let deck = Deck(
        name: "Deck of Several Things",
        source: "HB",
        cards: [.init(sun.identifier), .init("Moon|Deck of Several Things|HB", count: 2)],
    )

    ScrollView {
        DeckView(deck: deck, cards: [sun])
            .entryImage { _ in
                LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom)
            }
            .tint(.statBlock)
            .padding()
    }
    .onOpenReference { opened = $0 }
    .popover(item: $opened) { reference in
        Text(verbatim: String(describing: reference))
            .padding()
    }
}
