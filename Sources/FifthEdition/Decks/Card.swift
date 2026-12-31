//
//  Card.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Card of a deck.
///
/// Cards belong to a set, which is usually named for the ``Deck`` they come in. Cards of different sets may share a
/// name, even in one book, so a card is identified by its ``identifier`` rather than its ``uid``.
///
/// ## Parsing
/// The collection of cards in the 5etools data is obtained by parsing ``Decks`` and iterating the ``Decks/cards``
/// collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Card: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the card.
    public var name: String

    /// Alternative names for the card.
    public var alias: Set<String> = []

    // MARK: Source

    /// Source identifier this card comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this card is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this card is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this card is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this card is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Other sources that the card comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that reference the card.
    public var referenceSources: Set<String> = []

    /// Where the card is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Card that this is a copy of.
    ///
    /// Set when the card is decoded as a ``Copy`` of its parent. It is encoded along with every property that was taken
    /// from the parent.
    public var copyOf: Identifier?

    // MARK: Stats

    /// Name of the set that the card belongs to.
    public var set: String

    /// Suit of the card, or `nil` when it doesn't have one.
    public var suit: Suit?

    /// Value of the card within its ``suit``.
    public var value: Value?

    // MARK: Entry

    /// Text of the card.
    public var entries: [Entry] = []

    // MARK: Media

    /// Picture of the front of the card.
    public var face: Entry.Image?

    /// Picture of the back of the card, when it differs from that of its deck.
    public var back: Entry.Image?
}

extension Card: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .card
}

extension Card: EditionStoring {}
