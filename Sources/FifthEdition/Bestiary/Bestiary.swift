//
//  Bestiary.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/25.
//

import MemberwiseInit

/// Bestiary of creatures published in an adventure or source book.
///
/// Each creature in the bestiary is parsed as a ``Creature`` and available through the ``creatures`` property, followed
/// by each of its ``Creature/versions``: those it writes, then the stat blocks of its ``Creature/variants``.
///
/// ## Parsing
/// The collection of bestiaries in the 5etools data can be iterated by parsing the index at ``location`` using
/// ``Index``. Each entry in the index maps a source identifier to the filename of the individual bestiary. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// The configuration holds what the copies in each bestiary need from other files, as described below. Decoding throws
/// an error when it is missing any of them.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .indexed(indexPath, basePath) = Bestiary.location {
///     let indexData = try Data(contentsOf: sourceURL.appending(path: indexPath))
///     let index = try decoder.decode(Index.self, from: indexData)
///
///     for path in index.entries.values {
///         let bestiaryURL = sourceURL.appending(path: basePath).appending(path: path)
///         let bestiaryData = try Data(contentsOf: bestiaryURL)
///         let bestiary = try decoder.decode(
///             Bestiary.self,
///             from: bestiaryData,
///             configuration: configuration,
///         )
///
///         // ...
///     }
/// }
/// ```
///
/// ## Copies
/// A creature may be a ``Copy`` of another, its parent, which may be in the same bestiary or another. A copy may also
/// apply templates from ``CreatureTemplates``. The ``CopyDecodingConfiguration`` holds those templates, and the
/// creatures of the bestiaries decoded so far:
///
/// ```swift
/// if case let .shared(path) = CreatureTemplates.location {
///     let templatesData = try Data(contentsOf: sourceURL.appending(path: path))
///     let templates = try decoder.decode(
///         CreatureTemplates.self,
///         from: templatesData,
///         configuration: editions,
///     )
///
///     configuration = CopyDecodingConfiguration<Creature>(
///         templates: templates.templates.reduce(into: [:]) { $0[$1.uid] = $1 },
///         editions: editions,
///     )
/// }
/// ```
///
/// When some are missing, decoding throws ``UnresolvedCopiesError``, which lists every creature and template the
/// bestiary needs, and whose sources say which bestiaries hold them. Decode those, add their creatures to the
/// configuration, then decode again:
///
/// ```swift
/// do {
///     bestiary = try decoder.decode(Bestiary.self, from: bestiaryData, configuration: configuration)
/// } catch let error as UnresolvedCopiesError {
///     let sources = error.sources[.creature, default: []]
///     // Decode the bestiaries of the sources.
///     for otherBestiary in otherBestiaries {
///         otherBestiary.addParents(to: &configuration)
///     }
///     bestiary = try decoder.decode(Bestiary.self, from: bestiaryData, configuration: configuration)
/// }
/// ```
///
/// Decoding without a configuration leaves out any creature whose parent is not in the same bestiary, or that applies a
/// template, along with anything that copies it. See <doc:Parsing#Resolving-Copies> for how to load every bestiary.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Bestiary: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the directory within the 5etools source archive containing the per-source data files.
    public static let jsonBasePath: String = "data/bestiary"

    /// Relative path of the index data file within the 5etools source archive.
    public static let jsonIndexPath: String = "\(jsonBasePath)/index.json"

    /// Collection of creatures.
    @Init(label: "_")
    public var creatures: [Creature]

    /// Metadata.
    public var meta: Meta?
}

extension Bestiary: ExpressibleByArrayLiteral {
    /// Initialize ``creatures`` from an array literal.
    public init(arrayLiteral elements: Creature...) {
        self.init(elements)
    }
}

extension Bestiary: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.creatures)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .indexed(indexPath: jsonIndexPath, basePath: jsonBasePath)
}

extension Bestiary: CopyableContentContainer {
    /// Returns a configuration that holds no parents or templates.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    /// - Returns: The configuration.
    public static func emptyConfiguration(editions: SourceEditions) -> CopyDecodingConfiguration<Creature> {
        CopyDecodingConfiguration<Creature>(editions: editions)
    }

    /// Adds content to the parents that a configuration holds.
    ///
    /// The configuration keeps any parent that it already holds with the same identity. Content of a kind that the
    /// container doesn't hold is ignored.
    ///
    /// - Parameters:
    ///   - contents: Content that copies may start from.
    ///   - entity: Kind of the content, as given by one of the ``collections``.
    ///   - configuration: Configuration to add to.
    public static func addParents(
        _ contents: [any CodableContent],
        of entity: Entity,
        to configuration: inout CopyDecodingConfiguration<Creature>,
    ) {
        guard entity == .creature else { return }
        configuration.addParents(contents)
    }
}
