//
//  LootTables.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Tables that say what treasure the characters find.
///
/// The treasure of one creature is an ``IndividualTreasure``, and that of many is a ``TreasureHoard``, or a
/// ``DragonHoard`` if they are unlucky enough to find a dragon. Hoards say how many gemstones, art objects and magic
/// items there are, and which tables each is in. Those are the ``gemstones`` and ``artObjects``, found by their
/// ``ValuablesTable/value``, and the ``magicItems``, found by their ``MagicItemTable/type``.
///
/// The tables of the 2014 and the 2024 books are both here, so use those that come from the ``CodableContent/source``
/// of the hoard. The dragon hoards use the 2014 tables.
///
/// ## Parsing
/// The collection of loot tables in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = LootTables.location {
///     let tablesData = try Data(contentsOf: sourceURL.appending(path: path))
///     let tables = try decoder.decode(LootTables.self, from: tablesData, configuration: editions)
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct LootTables: Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/loot.json"

    /// Collection of individual treasure.
    public var individualTreasures: [IndividualTreasure] = []

    /// Collection of treasure hoards.
    public var hoards: [TreasureHoard] = []

    /// Collection of tables of gemstones, by their value.
    public var gemstones: [ValuablesTable] = []

    /// Collection of tables of art objects, by their value.
    public var artObjects: [ValuablesTable] = []

    /// Collection of tables of magic items.
    public var magicItems: [MagicItemTable] = []

    /// Rows of the table of mundane items that dragons have.
    public var dragonMundaneItems: [LootItem] = []

    /// Collection of dragon hoards.
    public var dragonHoards: [DragonHoard] = []

    /// Metadata.
    public var meta: Meta?
}

extension LootTables: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.individualTreasures),
        .init(\.hoards),
        .init(\.gemstones),
        .init(\.artObjects, entity: .artObjectTable),
        .init(\.magicItems),
        .init(\.dragonHoards),
    ]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
