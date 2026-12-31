//
//  NameTableGroup.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Group of tables of names, usually for one species or culture.
///
/// ## Parsing
/// The collection of name tables in the 5etools data is obtained by parsing ``NameTables`` and iterating the
/// ``NameTables/groups`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct NameTableGroup: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the group.
    public var name: String

    // MARK: Source

    /// Source identifier this group comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this group is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this group is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this group is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this group is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Whether this group is from a legacy source.
    public var isLegacy: Bool = false

    /// Where the group is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    // MARK: Entry

    /// Tables of the group.
    public var tables: [NameTable]
}

extension NameTableGroup: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .nameTableGroup
}

extension NameTableGroup: EditionStoring {}
