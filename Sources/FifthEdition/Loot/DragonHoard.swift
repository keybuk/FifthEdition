//
//  DragonHoard.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Treasure that a dragon sleeps on, by its age.
///
/// ## Parsing
/// The collection of dragon hoards in the 5etools data is obtained by parsing ``LootTables`` and iterating the
/// ``LootTables/dragonHoards`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct DragonHoard: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Age of the dragon, such as "Wyrmling".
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

    /// Dice to roll for the number of each coin.
    public var coins: [Coin: Dice]

    /// Dice to roll for the number of mundane items, each found in ``LootTables/dragonMundaneItems``.
    public var mundaneItems: Dice

    /// Gemstones in the hoard.
    public var gemstones: HoardValuables

    /// Art objects in the hoard.
    public var artObjects: HoardValuables

    /// Magic items in the hoard, which may come from more than one table.
    public var magicItems: [HoardMagicItems]
}

extension DragonHoard: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .dragonHoard
}

extension DragonHoard: EditionStoring {}
