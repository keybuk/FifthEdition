//
//  Taxonomy.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Species of characters, and their subspecies.
///
/// Each species is parsed as a ``Species`` and available through the ``species`` property, and each subspecies as a
/// ``Subspecies`` through the ``subspecies`` property.
///
/// ## Parsing
/// The collection of species in the 5etools data can be obtained by parsing the file at ``location``. See <doc:Parsing>
/// for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Taxonomy.location {
///     let taxonomyData = try Data(contentsOf: sourceURL.appending(path: path))
///     let taxonomy = try decoder.decode(
///         Taxonomy.self,
///         from: taxonomyData,
///         configuration: Taxonomy.emptyConfiguration(editions: editions),
///     )
///
///     // ...
/// }
/// ```
///
/// ## Copies
/// A species or subspecies may be a ``Copy`` of another, its parent. Decoding with a ``DecodingConfiguration`` resolves
/// every copy, or throws ``UnresolvedCopiesError`` when neither the file nor the configuration holds its parent. No
/// copy in the 5etools data has a parent in another file, so an empty configuration is enough. Decoding without one
/// leaves out any copy whose parent is not in the file, and the versions of any subspecies whose species is not. See
/// <doc:Parsing#Resolving-Copies> for more.
///
/// ## Versions
/// A species may have versions, such as a dragonborn of each color. Each is a complete species, and follows the species
/// that it is a version of. The versions of a subspecies are complete species too, which come after all of the others.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Taxonomy: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/races.json"

    /// Collection of species.
    public var species: [Species] = []

    /// Collection of subspecies.
    public var subspecies: [Subspecies] = []

    /// Metadata.
    public var meta: Meta?
}

extension Taxonomy: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.species),
        .init(\.subspecies),
    ]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}

extension Taxonomy: CopyableContentContainer {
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
        case .species: configuration.species.addParents(contents)
        case .subspecies: configuration.subspecies.addParents(contents)
        default: break
        }
    }
}
