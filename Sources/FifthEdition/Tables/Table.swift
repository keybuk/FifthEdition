//
//  Table.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import MemberwiseInit

/// Table, or group of tables, published in a source book.
///
/// The publication properties are those of the table itself, while ``content`` holds the same
/// ``Entry/Table`` values that are found within the entries of other content.
///
/// ## Parsing
/// The collection of tables in the 5etools data is obtained by parsing ``Tables`` and iterating the ``Tables/tables``
/// collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Table: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the table.
    public var name: String

    // MARK: Source

    /// Source identifier this table comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this table is present in SRD 5.1
    public var srd: Reference?

    /// Whether this table is present in SRD 5.2
    public var srd52: Reference?

    /// Whether this table is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this table is present in 5.5e/2024 Basic Rules
    public var basicRules2024: Reference?

    /// Whether this table is from a legacy source.
    public var isLegacy: Bool = false

    /// Other sources that the table comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that reference the table.
    public var referenceSources: Set<String> = []

    /// Where the table is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Chapter of ``source`` that the table is found in.
    public var chapter: Chapter?

    /// Content whose text the table is found in, for one that isn't from a ``chapter``.
    ///
    /// For homebrew use only.
    public var parent: Parent?

    // MARK: Entry

    /// Table, or group of tables.
    public var content: Content
}

extension Table: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .table
}

extension Table: EditionStoring {}

public extension Table {
    /// Content of a table.
    ///
    /// The name, source, and other publication properties of a ``table(_:)`` are those of the ``Table``, and
    /// are not repeated in the ``Entry/Table``.
    enum Content: Equatable, Hashable, Sendable {
        /// Single table.
        case table(Entry.Table)

        /// Group of related tables.
        case tableGroup([Entry.Table])
    }
}

public extension Table {
    /// Chapter that a table is found in.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Chapter: Codable, Equatable, Hashable, Sendable {
        /// Name of the chapter.
        public var name: String?

        /// Type and ordinal of the chapter.
        public var ordinal: Ordinal?

        /// Index of the chapter within the source.
        public var index: Int?
    }
}
