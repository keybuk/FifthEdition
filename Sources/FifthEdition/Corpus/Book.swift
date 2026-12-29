//
//  Book.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 4/8/26.
//

import Foundation
import MemberwiseInit

/// Information about a published source book.
///
/// ## Parsing
/// The collection of published source book information in the 5etools data is obtained by parsing ``Books`` and
/// iterating the ``Books/books`` collection. The text of a book is parsed from a file of its own, and is in
/// ``entries``.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Book: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the book.
    public var name: String

    /// Other names the book is known by.
    ///
    /// Usually used to prefix with a collection name, for example:
    /// - ``name``: `"Astral Adventurer's Guide"`
    /// - ``alias``: `["Spelljammer: Astral Adventurer's Guide"]`
    ///
    /// Also sometimes used to provide the collection name, for example:
    /// - ``name``: `"Sigil and the Outlands"`
    /// - ``alias``: `["Planescape: Adventures in the Multiverse"]`
    public var alias: [String] = []

    /// Unique identifier used to reference this book in links.
    ///
    /// Usually identical to ``source`` with a few exceptions for legacy data reaons.
    public var id: String

    // MARK: Source

    /// Source identifier this book belongs to.
    public var source: String

    /// Source identifier of the collection this book belongs to.
    ///
    /// Used for _packages_ of related books, e.g. `"SAiS"`.
    public var parentSource: String?

    /// Kind of publication, used for grouping.
    public var group: Group

    /// Date of publication.
    public var published: Date

    /// Date of most recent revision.
    public var revised: Date?

    /// Author name.
    public var author: String?

    // MARK: Media

    /// Cover image.
    ///
    /// Preferred sizes are 300 × 300px or 600 × 600px.
    public var cover: MediaHref?

    /// Artist credited for the cover image.
    public var coverCredit: String?

    // MARK: Contents

    /// Table of contents.
    public var contents: [Contents] = []

    // MARK: Entry

    /// Text of the book, with an entry for each item in ``contents``.
    ///
    /// The text of each book is in a file of its own, so this is empty until that is read, see
    /// <doc:Parsing#Reading-Books-and-Adventures>. It is encoded by ``Books`` and ``Homebrew``, and not with the book.
    public var entries: [Entry] = []
}

extension Book: DecodableContent {
    /// Kind of content that this is.
    public static let entity: Entity = .book
}

extension Book: PublishedCorpus {}

public extension Book {
    /// Kinds of source book publications, used for grouping.
    enum Group: String, CaseIterable, Codable, Sendable {
        /// Core rulebook.
        case core

        /// Book supplementing the core rules.
        case supplement

        /// Alternate printing of a supplement.
        case supplementAlt = "supplement-alt"

        /// Campaign setting.
        case setting

        /// Alternate printing of a campaign setting.
        case settingAlt = "setting-alt"

        /// Prerelease material, such as Unearthed Arcana.
        case prerelease

        /// Homebrew content.
        case homebrew

        /// Dungeon Master's screen.
        case screen

        /// Book for organized play, such as the Adventurers League.
        case organizedPlay = "organized-play"

        /// Recipe book.
        case recipe

        /// Homecraft publication.
        case homecraft

        /// Book in no other group.
        case other
    }
}
