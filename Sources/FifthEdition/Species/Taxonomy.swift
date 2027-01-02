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
/// ``Subspecies`` through the ``subspecies`` property. The lore and images of both are in the ``fluff`` property.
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
/// The fluff is in another file, at ``fluffLocation``, which also decodes to this container.
///
/// ## Copies
/// A species or subspecies may be a ``Copy`` of another, its parent, and so may fluff. Decoding with a
/// ``DecodingConfiguration`` resolves every copy, or throws ``UnresolvedCopiesError`` when neither the file nor the
/// configuration holds its parent. No copy in the 5etools data has a parent in another file, so an empty configuration
/// is enough. See <doc:Parsing#Resolving-Copies> for more.
///
/// ## Versions
/// A species may have versions, such as a dragonborn of each color. Each is a complete species, and follows the species
/// that it is a version of. The versions of a subspecies are complete species too, which come after all of the others.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Taxonomy: Encodable, Equatable, Hashable, Sendable {
    /// Collection of species.
    public var species: [Species] = []

    /// Collection of subspecies.
    public var subspecies: [Subspecies] = []

    /// Lore about species and subspecies, and images of them.
    ///
    /// That of a subspecies has the name of the species that the subspecies makes, such as "Dwarf (Hill)".
    public var fluff: [Fluff<Species>] = []

    /// Metadata.
    public var meta: Meta?
}

extension Taxonomy: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.species, location: location),
        .init(\.subspecies, location: location),
        .init(\.fluff, location: fluffLocation),
    ]

    /// Where the data file of the ``fluff`` is found.
    public static let fluffLocation: ContentLocation = .shared(path: "data/fluff-races.json")

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: "data/races.json")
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
        case .speciesFluff: configuration.fluff.addParents(contents)
        default: break
        }
    }
}
