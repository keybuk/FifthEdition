//
//  ValuablesTable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Table of gemstones, or of art objects, that are all worth the same.
///
/// Every row is as likely as the others, so roll a die with as many sides as there are rows.
///
/// ## Parsing
/// The collection of gemstones in the 5etools data is obtained by parsing ``LootTables`` and iterating the
/// ``LootTables/gemstones`` collection, and that of art objects by iterating ``LootTables/artObjects``.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct ValuablesTable: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the table, such as "50 GP Gemstones".
    public var name: String

    // MARK: Source

    /// Source identifier this table comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this table is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this table is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this table is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this table is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Where the table is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    // MARK: Stats

    /// Value of each gemstone or art object, in gold pieces.
    public var value: Int

    /// Description of each gemstone or art object, which may contain inline markup, see <doc:Markup>.
    public var rows: [String]
}

extension ValuablesTable: PublishedContent {
    /// Kind of content that this is.
    ///
    /// The collection of ``LootTables/artObjects`` has a kind of its own.
    public static let entity: Entity = .gemstoneTable
}

extension ValuablesTable: EditionStoring {}
