//
//  Deck.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Deck of cards.
///
/// The deck holds a ``CardReference`` for each card, in order, rather than the ``Card`` itself.
///
/// ## Parsing
/// The collection of decks in the 5etools data is obtained by parsing ``Decks`` and iterating the ``Decks/decks``
/// collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Deck: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the deck.
    public var name: String

    /// Alternative names for the deck.
    public var alias: Set<String> = []

    // MARK: Source

    /// Source identifier this deck comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this deck is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this deck is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this deck is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this deck is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Other sources that the deck comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that reference the deck.
    public var referenceSources: Set<String> = []

    /// Where the deck is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Deck that this is a copy of.
    ///
    /// Set when the deck is decoded as a ``Copy`` of its parent. It is encoded along with every property that was taken
    /// from the parent.
    public var copyOf: UID?

    // MARK: Stats

    /// Cards in the deck, in order.
    ///
    /// A card that is in the deck more than once may be repeated, or have a ``CardReference/count``.
    public var cards: [CardReference]

    /// Ways to lay out the cards of the deck.
    public var spreads: [Spread] = []

    // MARK: Entry

    /// Description of the deck.
    public var entries: [Entry] = []

    // MARK: Media

    /// Picture of the back of the cards.
    public var back: Entry.Image?

    /// Whether there are pictures of the cards.
    public var hasCardArt: Bool = false
}

extension Deck: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .deck
}

extension Deck: EditionStoring {}
