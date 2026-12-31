//
//  MagicItemTable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Table of magic items.
///
/// Roll a d100, and find the row that matches it.
///
/// ## Parsing
/// The collection of magic item tables in the 5etools data is obtained by parsing ``LootTables`` and iterating the
/// ``LootTables/magicItems`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct MagicItemTable: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the table, such as "Magic Item Table A".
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

    /// Type of the table, which hoards refer to it by.
    public var type: TableType

    /// Rows of the table, in the order of the rolls that match them.
    public var rows: [LootItem]
}

extension MagicItemTable: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .magicItemTable
}

extension MagicItemTable: EditionStoring {}

public extension MagicItemTable {
    /// Letter of a table in the 2014 Dungeon Master's Guide.
    ///
    /// Tables A to E have minor items, and F to I have major items, with rarer ones further on.
    enum Letter: String, CaseIterable, Sendable {
        /// Table A, of minor items that are common.
        case a = "A"

        /// Table B, of minor items that are uncommon.
        case b = "B"

        /// Table C, of minor items that are rare.
        case c = "C"

        /// Table D, of minor items that are very rare.
        case d = "D"

        /// Table E, of minor items that are legendary.
        case e = "E"

        /// Table F, of major items that are uncommon.
        case f = "F"

        /// Table G, of major items that are rare.
        case g = "G"

        /// Table H, of major items that are very rare.
        case h = "H"

        /// Table I, of major items that are legendary.
        case i = "I"
    }
}

public extension MagicItemTable {
    /// Type of a table of magic items.
    ///
    /// The 2014 tables have a letter. In the 2024 books, a table for the levels of the characters gives the rarity
    /// of an item, and a table for a theme and that rarity gives the item.
    enum TableType: Equatable, Hashable, Sendable {
        /// Table of the rarities of items for characters of a range of levels, from the 2024 books.
        case levels(ClosedRange<Int>)

        /// Table with a letter, from the 2014 books.
        case lettered(Letter)

        /// Table of the items with a theme and a rarity, from the 2024 books.
        case themed(Theme, Rarity)
    }
}

public extension MagicItemTable {
    /// Theme of the items of a table in the 2024 Dungeon Master's Guide.
    enum Theme: String, CaseIterable, Sendable {
        /// Items of arcane magic, such as scrolls and staffs.
        case arcana

        /// Weapons and armor.
        case armaments

        /// Items that are useful outside of a fight, such as a bag of holding.
        case implements

        /// Items of divine magic, such as holy symbols.
        case relics
    }
}
