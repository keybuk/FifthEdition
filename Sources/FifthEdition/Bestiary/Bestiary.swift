//
//  Bestiary.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/25.
//

import MemberwiseInit

/// Bestiary of creatures published in an adventure or source book.
///
/// Each creature in the bestiary is parsed as a ``Creature`` and available through the ``creature`` property, followed
/// by each of its ``Creature/versions``: those it writes, then the stat blocks of its ``Creature/variants``.
///
/// ## Parsing
/// The collection of bestiaries in the 5etools data can be iterated by parsing ``jsonIndexPath`` using ``Index``. Each
/// entry in the index maps a source identifier to the filename under ``jsonBasePath`` for the individual bestiary.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// let bestiaryIndexURL = sourceURL.appending(path: Bestiary.jsonIndexPath)
/// let bestiaryIndexData = try Data(contentsOf: bestiaryIndexURL)
/// let bestiaryIndex = try decoder.decode(Index.self, from: bestiaryIndexData)
///
/// for (_, path) in bestiaryIndex.entries {
///     // Parse bestiary.
///     let bestiaryURL = bestiaryIndexURL
///         .deletingLastPathComponent()
///         .appending(path)
///     let bestiaryData = try Data(contentsOf: bestiaryURL)
///     let bestiary = try decoder.decode(Bestiary.self, from: bestiaryData)
///
///     // ...
/// }
/// ```
///
/// ## Copies
/// A creature may be a ``Copy`` of another, its parent, which may be in the same bestiary or another.
/// A copy may also apply templates from ``CreatureTemplates``. Decoding a bestiary resolves each copy whose parent is
/// in the same bestiary, decoding the parent first, and leaves out any creature whose parent is not, or that applies a
/// template, along with anything that copies it.
///
/// To resolve copies of creatures in other bestiaries, and those that apply templates, decode with a
/// ``CopyDecodingConfiguration`` holding them. When some are missing, decoding throws ``UnresolvedCopiesError``, which
/// lists every creature and template the bestiary needs, and whose sources say which bestiaries hold them. Decode
/// those, then decode again:
///
/// ```swift
/// var configuration = CopyDecodingConfiguration<Creature>()
/// do {
///     bestiary = try decoder.decode(Bestiary.self, from: bestiaryData, configuration: configuration)
/// } catch let error as UnresolvedCopiesError {
///     // Use the sources of error.uids to find the bestiaries holding them.
///     configuration.parents = ...
///     configuration.templates = ...
///     bestiary = try decoder.decode(Bestiary.self, from: bestiaryData, configuration: configuration)
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Bestiary: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the directory within the 5etools source archive containing the per-source data files.
    public static let jsonBasePath: String = "data/bestiary"

    /// Relative path of the index data file within the 5etools source archive.
    public static let jsonIndexPath: String = "\(jsonBasePath)/index.json"

    /// Collection of creatures.
    @Init(label: "_")
    public var creature: [Creature]

    /// Metadata.
    public var meta: Meta?
}

extension Bestiary: ExpressibleByArrayLiteral {
    /// Initialize ``creature`` from an array literal.
    public init(arrayLiteral elements: Creature...) {
        self.init(elements)
    }
}

extension Bestiary: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.creature)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .indexed(indexPath: jsonIndexPath, basePath: jsonBasePath)
}
