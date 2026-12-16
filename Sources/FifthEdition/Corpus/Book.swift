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
/// iterating the ``Books/book`` collection.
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
}

public extension Book {
    /// Kinds of source book publications, used for grouping.
    enum Group: String, CaseIterable, Codable, Sendable {
        case core
        case supplement
        case supplementAlt = "supplement-alt"
        case setting
        case settingAlt = "setting-alt"
        case prerelease
        case homebrew
        case screen
        case organizedPlay = "organized-play"
        case recipe
        case homecraft
        case other
    }
}
