//
//  IndividualTreasure.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Treasure that a single creature carries, by its challenge rating.
///
/// Roll a d100, and find the row that matches it to see which coins the creature has.
///
/// ## Parsing
/// The collection of individual treasure in the 5etools data is obtained by parsing ``LootTables`` and iterating the
/// ``LootTables/individualTreasures`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct IndividualTreasure: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the treasure, which says the challenge ratings that it is for.
    public var name: String

    // MARK: Source

    /// Source identifier this treasure comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this treasure is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this treasure is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this treasure is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this treasure is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Where the treasure is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    // MARK: Stats

    /// Challenge ratings of the creatures that have the treasure.
    public var challengeRatings: ClosedRange<ChallengeRating>

    /// Rows of the table, in the order of the rolls that match them.
    public var rows: [Row]
}

extension IndividualTreasure: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .individualTreasure
}

extension IndividualTreasure: EditionStoring {}

public extension IndividualTreasure {
    /// Row of a table of individual treasure.
    @MemberwiseInit(.public)
    struct Row: Equatable, Hashable, Sendable {
        /// Rolls of a d100 that match the row.
        public var rolls: ClosedRange<Int>

        /// Dice to roll for the number of each coin.
        public var coins: [Coin: Dice]
    }
}
