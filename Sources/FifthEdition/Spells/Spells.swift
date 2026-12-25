//
//  Spells.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import MemberwiseInit

/// Spells published in an adventure or source book.
///
/// Each spell is parsed as a ``Spell`` and available through the ``spell`` property.
///
/// ## Parsing
/// The collection of spell files in the 5etools data can be iterated by parsing ``jsonIndexPath`` using
/// ``Index``. Each entry in the index maps a source identifier to the filename under ``jsonBasePath`` for the
/// individual spell file.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// let spellIndexURL = sourceURL.appending(path: Spells.jsonIndexPath)
/// let spellIndexData = try Data(contentsOf: spellIndexURL)
/// let spellIndex = try decoder.decode(Index.self, from: spellIndexData)
///
/// for (_, path) in spellIndex.entries {
///     // Parse spells.
///     let spellsURL = spellIndexURL
///         .deletingLastPathComponent()
///         .appending(path)
///     let spellsData = try Data(contentsOf: spellsURL)
///     let spells = try decoder.decode(Spells.self, from: spellsData)
///
///     // ...
/// }
/// ```
///
/// ## Copies
/// A spell may be a ``Copy`` of another, its parent. Decoding resolves each copy whose parent is in the same file, and
/// leaves out any whose parent is not. To resolve those too, decode with a ``CopyDecodingConfiguration`` that holds the
/// parents; decoding then throws ``UnresolvedCopiesError`` when one is missing.
///
/// ## Classes
/// The classes that can learn each spell are not part of the spell itself, and are instead parsed from
/// ``SpellSources/jsonPath`` using ``SpellSources``.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Spells: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the directory within the 5etools source archive containing the per-source data files.
    public static let jsonBasePath: String = "data/spells"

    /// Relative path of the index data file within the 5etools source archive.
    public static let jsonIndexPath: String = "\(jsonBasePath)/index.json"

    /// Collection of spells.
    @Init(label: "_")
    public var spell: [Spell]

    /// Metadata.
    public var meta: Meta?
}

extension Spells: ExpressibleByArrayLiteral {
    /// Initialize ``spell`` from an array literal.
    public init(arrayLiteral elements: Spell...) {
        self.init(elements)
    }
}

extension Spells: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.spell)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .indexed(indexPath: jsonIndexPath, basePath: jsonBasePath)
}
