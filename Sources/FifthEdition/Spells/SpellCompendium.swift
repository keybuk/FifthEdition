//
//  SpellCompendium.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import MemberwiseInit

/// Compendium of spells published in an adventure or source book.
///
/// Each spell in the compendium is parsed as a ``Spell`` and available through the ``spell`` property.
///
/// ## Parsing
/// The collection of spell compendiums in the 5etools data can be iterated by parsing ``jsonIndexPath`` using
/// ``Index``. Each entry in the index maps a source identifier to the filename under ``jsonBasePath`` for the
/// individual compendium.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// let spellIndexURL = sourceURL.appending(path: SpellCompendium.jsonIndexPath)
/// let spellIndexData = try Data(contentsOf: spellIndexURL)
/// let spellIndex = try decoder.decode(Index.self, from: spellIndexData)
///
/// for (_, path) in spellIndex.entries {
///     // Parse spell compendium.
///     let compendiumURL = spellIndexURL
///         .deletingLastPathComponent()
///         .appending(path)
///     let compendiumData = try Data(contentsOf: compendiumURL)
///     let compendium = try decoder.decode(SpellCompendium.self, from: compendiumData)
///
///     // ...
/// }
/// ```
///
/// The classes that can learn each spell are not part of the spell itself, and are instead parsed from
/// ``SpellSources/jsonPath`` using ``SpellSources``.
@MemberwiseInit(.public, _optionalsDefaultNil: true)
public struct SpellCompendium: Codable, Equatable, Sendable {
    /// Relative path of the directory within the 5etools source archive containing the per-source data files.
    public static let jsonBasePath: String = "data/spells"

    /// Relative path of the index data file within the 5etools source archive.
    public static let jsonIndexPath: String = "\(jsonBasePath)/index.json"

    /// Spells in the compendium.
    public var spell: [Spell] = []

    /// Metadata about the compendium.
    public var meta: Meta?
}
