//
//  Adventure.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/2/26.
//

import Foundation
import MemberwiseInit

/// Information about a published adventure.
///
/// ## Parsing
/// The collection of published adventure information in the 5etools data is obtained by parsing ``Adventures`` and
/// iterating the ``Adventures/adventures`` collection. The text of an adventure is parsed from a file of its own, and
/// is in ``entries``.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Adventure: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the adventure.
    public var name: String

    /// Other names the adventure is known by.
    ///
    /// Usually used to prefix with a collection name, for example:
    /// - ``name``: `"Light of Xaryxis"`
    /// - ``alias``: `["Spelljammer: Light of Xaryxis"]`
    ///
    /// Also sometimes used to provide the collection name, for example:
    /// - ``name``: `"Turn of Fortune's Wheel"`
    /// - ``alias``: `["Planescape: Adventures in the Multiverse"]`
    public var alias: [String] = []

    /// Unique identifier used to reference this adventure in links.
    ///
    /// This is distinct from ``source`` since a single source might contain multiple adventures.
    public var id: String

    // MARK: Source

    /// Source identifier this adventure belongs to.
    public var source: String

    /// Source identifier of the collection this adventure belongs to.
    ///
    /// Used for sources which contain multiple adventures, e.g. `"TftYP"`.
    public var parentSource: String?

    /// Kind of publication, used for grouping.
    public var group: Group

    /// Date of publication.
    public var published: Date

    /// Date of most recent revision.
    public var revised: Date?

    /// Sorting order within a single source.
    public var publishedOrder: Int?

    /// Author name.
    public var author: String?

    // MARK: Stats

    /// Range of character levels players will play through.
    public var level: Level

    /// Adventurers League average player level.
    ///
    /// - Note: For use in homebrew.
    public var alAveragePlayerLevel: Int?

    /// Adventurers League length in hours.
    ///
    /// - Note: For use in homebrew.
    public var alLength: ClosedRange<Int>?

    /// Adventurers League identifier.
    ///
    /// - Note: For use in homebrew.
    public var alId: String?

    /// Storyline common to one or more adventures.
    public var storyline: Storyline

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

    /// Text of the adventure, with an entry for each item in ``contents``.
    ///
    /// The text of each adventure is in a file of its own, so this is empty until that is read, see
    /// <doc:Parsing#Reading-Books-and-Adventures>. It is encoded by ``Adventures`` and ``Homebrew``, and not with the
    /// adventure.
    public var entries: [Entry] = []
}

extension Adventure: DecodableContent {
    /// Kind of content that this is.
    public static let entity: Entity = .adventure
}

extension Adventure: PublishedCorpus {}

public extension Adventure {
    /// Kinds of adventure publications, used for grouping.
    enum Group: String, CaseIterable, Codable, Sendable {
        /// Adventure supplementing the core rules.
        case supplement

        /// Alternate printing of a supplement.
        case supplementAlt = "supplement-alt"

        /// Prerelease material, such as Unearthed Arcana.
        case prerelease

        /// Homebrew content.
        case homebrew

        /// Adventure for organized play, such as the Adventurers League.
        case organizedPlay = "organized-play"

        /// Adventure in no other group.
        case other
    }
}

public extension Adventure {
    /// Character levels that the adventure ranges across.
    enum Level: Equatable, Hashable, Sendable {
        /// Range of character levels.
        case range(ClosedRange<Int>)

        /// Special rules, given as human-readable text.
        case special(String)
    }
}

extension Adventure.Level: ExpressibleByStringLiteral {
    /// Initialize ``special(_:)`` from a string literal.
    public init(stringLiteral value: String) {
        self = .special(value)
    }
}

extension Adventure.Level: CustomStringConvertible {
    public var description: String {
        switch self {
        case let .range(range): "\(range.lowerBound)–\(range.upperBound)"
        case let .special(special): special
        }
    }
}
