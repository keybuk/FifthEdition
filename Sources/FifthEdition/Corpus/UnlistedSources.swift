//
//  UnlistedSources.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

/// Sources that are neither books nor adventures.
///
/// Each source is an ``UnlistedSource``, and available through the ``unlistedSource`` property. Together with ``Books``
/// and ``Adventures``, they give a name to every source that content comes from.
///
/// ```swift
/// let unlistedSources = UnlistedSources()
/// let source = unlistedSources.unlistedSource.first { $0.source == "SADS" }
/// source?.name  // "Sapphire Anniversary Dice Set"
/// ```
public struct UnlistedSources: Equatable, Hashable, Sendable {
    /// Collection of sources, sorted by source identifier.
    ///
    /// Includes sources that content only appears in as well, such as in ``Creature/otherSources``.
    public let unlistedSource: [UnlistedSource] = [
        // From `SOURCE_JSON_TO_FULL` and `SOURCE_JSON_TO_DATE` in `js/parser.js`; no 5etools data file has them.
        UnlistedSource(name: "Dragon Delves", source: "DrDe", published: Date(year: 2025, month: 7, day: 8)),
        UnlistedSource(name: "Elemental Evil Player's Companion",
                       source: "EEPC",
                       published: Date(year: 2015, month: 3, day: 10)),
        UnlistedSource(name: "Elemental Evil: Trinkets", source: "EET", published: Date(year: 2015, month: 3, day: 10)),
        UnlistedSource(name: "Essentials Kit", source: "ESK", published: Date(year: 2019, month: 6, day: 24)),
        UnlistedSource(name: "Honor Among Thieves: Legendary Magic Items",
                       source: "HAT-LMI",
                       published: Date(year: 2023, month: 3, day: 31)),
        UnlistedSource(name: "Heroes' Feast: The Deck of Many Morsels",
                       source: "HFDoMM",
                       published: Date(year: 2026, month: 9, day: 15)),
        UnlistedSource(name: "Monstrous Compendium Volume 2: Dragonlance Creatures",
                       source: "MCV2DC",
                       published: Date(year: 2022, month: 12, day: 5)),
        UnlistedSource(name: "Monstrous Compendium Volume 3: Minecraft Creatures",
                       source: "MCV3MC",
                       published: Date(year: 2023, month: 3, day: 28)),
        UnlistedSource(name: "Mordenkainen's Fiendish Folio",
                       source: "MFF",
                       published: Date(year: 2019, month: 11, day: 12)),
        UnlistedSource(name: "Misplaced Monsters: Volume 1",
                       source: "MisMV1",
                       published: Date(year: 2023, month: 5, day: 3)),
        UnlistedSource(name: "Misplaced Monsters: Volume 2",
                       source: "MisMV2",
                       published: Date(year: 2026, month: 12, day: 2)),
        UnlistedSource(name: "The Rise of Tiamat Online Supplement",
                       source: "RoTOS",
                       published: Date(year: 2014, month: 11, day: 4)),
        UnlistedSource(name: "Sapphire Anniversary Dice Set",
                       source: "SADS",
                       published: Date(year: 2019, month: 12, day: 12)),
        UnlistedSource(name: "Tales from the Yawning Portal",
                       source: "TftYP",
                       published: Date(year: 2017, month: 4, day: 4)),
        UnlistedSource(name: "Tyranny of Dragons", source: "ToD", published: Date(year: 2019, month: 10, day: 22)),
        UnlistedSource(name: "Unearthed Arcana: The Mystic Class",
                       source: "UATheMysticClass",
                       published: Date(year: 2017, month: 3, day: 13)),
        UnlistedSource(name: "Vecna Dossier", source: "VD", published: Date(year: 2022, month: 6, day: 9)),
    ]

    /// Creates the collection of sources.
    public init() {}
}
