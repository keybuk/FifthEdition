//
//  Spells.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import MemberwiseInit

/// Spells published in an adventure or source book.
///
/// Each spell is parsed as a ``Spell`` and available through the ``spells`` property. The lore and images of spells
/// are in the ``fluff`` property.
///
/// ## Parsing
/// The collection of spell files in the 5etools data can be iterated by parsing the index at ``location`` using
/// ``Index``. Each entry in the index maps a source identifier to the filename of the individual spell file. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .indexed(indexPath, basePath) = Spells.location {
///     let indexData = try Data(contentsOf: sourceURL.appending(path: indexPath))
///     let index = try decoder.decode(Index.self, from: indexData)
///
///     for path in index.entries.values {
///         let spellsURL = sourceURL.appending(path: basePath).appending(path: path)
///         let spellsData = try Data(contentsOf: spellsURL)
///         let spells = try decoder.decode(
///             Spells.self,
///             from: spellsData,
///             configuration: Spells.emptyConfiguration(editions: editions),
///         )
///
///         // ...
///     }
/// }
/// ```
///
/// The fluff of each source is in another file, which also decodes to this container. The index of those is at
/// ``fluffLocation``.
///
/// ## Copies
/// A spell may be a ``Copy`` of another, its parent, and so may fluff. Decoding with a ``DecodingConfiguration``
/// resolves every copy, or throws ``UnresolvedCopiesError`` when neither the file nor the configuration holds its
/// parent. No copy in the 5etools data has a parent in another file, so an empty configuration is enough. See
/// <doc:Parsing#Resolving-Copies> for more.
///
/// ## Classes
/// The classes that can learn each spell are not part of the spell itself, and are instead parsed using
/// ``SpellSources``.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Spells: Encodable, Equatable, Hashable, Sendable {
    /// Collection of spells.
    @Init(label: "_")
    public var spells: [Spell] = []

    /// Lore about spells, and images of them.
    public var fluff: [Fluff<Spell>] = []

    /// Metadata.
    public var meta: Meta?
}

extension Spells: ExpressibleByArrayLiteral {
    /// Initialize ``spells`` from an array literal.
    public init(arrayLiteral elements: Spell...) {
        self.init(elements)
    }
}

extension Spells: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.spells, location: location),
        .init(\.fluff, location: fluffLocation),
    ]

    /// Where the data files of the ``fluff`` are found.
    public static let fluffLocation: ContentLocation = .indexed(
        indexPath: "data/spells/fluff-index.json",
        basePath: "data/spells",
    )

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .indexed(indexPath: "data/spells/index.json", basePath: "data/spells")
}

extension Spells: CopyableContentContainer {
    /// Returns a configuration that holds no parents or templates.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    /// - Returns: The configuration.
    public static func emptyConfiguration(editions: SourceEditions) -> DecodingConfiguration {
        DecodingConfiguration(editions: editions)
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
        to configuration: inout DecodingConfiguration,
    ) {
        switch entity {
        case .spell: configuration.spells.addParents(contents)
        case .spellFluff: configuration.fluff.addParents(contents)
        default: break
        }
    }
}
