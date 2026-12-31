//
//  TreasureHoard.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Treasure amassed by a group of creatures, by the challenge rating of their leader.
///
/// Every hoard has the ``coins``. Roll a d100, and find the row that matches it to see what else is there.
///
/// ## Parsing
/// The collection of treasure hoards in the 5etools data is obtained by parsing ``LootTables`` and iterating the
/// ``LootTables/hoards`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct TreasureHoard: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the hoard, which says the challenge ratings that it is for.
    public var name: String

    // MARK: Source

    /// Source identifier this hoard comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this hoard is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this hoard is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this hoard is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this hoard is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Where the hoard is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    // MARK: Stats

    /// Challenge ratings of the creatures that have the treasure.
    public var challengeRatings: ClosedRange<ChallengeRating>

    /// Dice to roll for the number of each coin.
    public var coins: [Coin: Dice]

    /// Rows of the table, in the order of the rolls that match them.
    public var rows: [Row]
}

extension TreasureHoard: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .treasureHoard
}

extension TreasureHoard: EditionStoring {}

public extension TreasureHoard {
    /// Row of a table of treasure hoards.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Row: Equatable, Hashable, Sendable {
        /// Rolls of a d100 that match the row.
        public var rolls: ClosedRange<Int>

        /// Gemstones in the hoard, if there are any.
        public var gemstones: HoardValuables?

        /// Art objects in the hoard, if there are any.
        public var artObjects: HoardValuables?

        /// Magic items in the hoard, which may come from more than one table.
        public var magicItems: [HoardMagicItems] = []
    }
}
