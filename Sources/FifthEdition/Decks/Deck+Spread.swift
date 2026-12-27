//
//  Deck+Spread.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

public extension Deck {
    /// Way to lay out the cards of a deck, to tell a fortune.
    ///
    /// Each card is dealt to one of the ``positions``, which gives it a meaning.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Spread: Equatable, Hashable, Sendable {
        /// Name of the spread.
        public var name: String

        /// Source identifier the spread comes from.
        public var source: String

        /// Page number in ``source``.
        public var page: Page?

        /// Description of the spread.
        public var entries: [Entry] = []

        /// Sections of adventures that say more about the spread.
        public var adventureSections: [Section] = []

        /// Sections of books that say more about the spread.
        public var bookSections: [Section] = []

        /// Positions that cards are dealt to, in order.
        public var positions: [Position]

        /// What the cards mean, in any position that doesn't say otherwise.
        public var outcomes: Outcomes = .init()
    }
}

public extension Deck.Spread {
    /// What cards mean when they are dealt, which an adventure or a book has an entry for.
    @MemberwiseInit(.public)
    struct Outcomes: Equatable, Hashable, Sendable {
        /// Identifier of the entry for each card, by the identifier of the adventure that has it.
        public var adventures: [String: [Card.Identifier: String]] = [:]

        /// Identifier of the entry for each card, by the identifier of the book that has it.
        public var books: [String: [Card.Identifier: String]] = [:]
    }
}

public extension Deck.Spread {
    /// Place in a spread that a card is dealt to.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Position: Equatable, Hashable, Sendable {
        /// Name of the position.
        public var name: String?

        /// What the card in the position means.
        public var entries: [Entry]

        /// Suits that the card is drawn from, or empty when it is drawn from the whole deck.
        public var suits: Set<Card.Suit> = []

        /// What each card means in the position, instead of what it means in the rest of the spread.
        public var outcomes: Outcomes = .init()
    }
}

public extension Deck.Spread {
    /// Section of an adventure or book.
    ///
    /// ## Format
    /// A section is parsed from the text to display for it, the identifier of the adventure or book, the index of the
    /// chapter, the heading of the section within the chapter, and the index of the heading when several are the same,
    /// separated by `|`. Only the first two are needed:
    /// ```swift
    /// Deck.Spread.Section(string: "Fortunes of Ravenloft|CoS|2|Fortunes of Ravenloft")
    /// Deck.Spread.Section(string: "Curse of Strahd|CoS")
    /// ```
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Section: Equatable, Hashable, Sendable {
        /// Text to display for the section.
        @Init(label: "_")
        public var name: String

        /// Identifier of the adventure or book.
        public var id: String

        /// Index of the chapter, from zero.
        public var chapter: Int?

        /// Heading of the section within the chapter.
        public var section: String?

        /// Index of the heading among those that are the same, from zero.
        public var index: Int?
    }
}

public extension Deck.Spread.Section {
    /// Initialize from a string in the format of a section.
    /// - Parameter string: Text, identifier, chapter, section, and index separated by `|`.
    init?(string: String) {
        let parts = string.split(separator: "|", omittingEmptySubsequences: false).map(String.init)
        guard (2...5).contains(parts.count), !parts[0].isEmpty, !parts[1].isEmpty else { return nil }

        name = parts[0]
        id = parts[1]
        if parts.count > 2, !parts[2].isEmpty {
            guard let chapter = Int(parts[2]) else { return nil }
            self.chapter = chapter
        }
        if parts.count > 3, !parts[3].isEmpty {
            section = parts[3]
        }
        if parts.count > 4, !parts[4].isEmpty {
            guard let index = Int(parts[4]) else { return nil }
            self.index = index
        }
    }

    /// Returns the section in its string format.
    var string: String {
        // Parts that are missing are left empty, unless nothing follows them.
        let parts = [name, id, chapter.map { "\($0)" }, section, index.map { "\($0)" }]
        let count = (parts.lastIndex { $0 != nil } ?? 0) + 1
        return parts.prefix(count).map { $0 ?? "" }.joined(separator: "|")
    }
}

extension Deck.Spread.Section: ExpressibleByStringLiteral {
    /// Initialize from a string literal by parsing as a string.
    public init(stringLiteral value: String) {
        guard let section = Self(string: value) else {
            fatalError("String literal must be a section of an adventure or book")
        }
        self = section
    }
}
