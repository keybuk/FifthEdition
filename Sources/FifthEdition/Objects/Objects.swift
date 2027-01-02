//
//  Objects.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Objects that can be damaged or put to use.
///
/// Each object is parsed as an ``Object`` and available through the ``objects`` property. The lore and images of
/// objects are in the ``fluff`` property.
///
/// ## Parsing
/// The collection of objects in the 5etools data can be obtained by parsing the file at ``location``. See <doc:Parsing>
/// for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Objects.location {
///     let objectsData = try Data(contentsOf: sourceURL.appending(path: path))
///     let objects = try decoder.decode(
///         Objects.self,
///         from: objectsData,
///         configuration: Objects.emptyConfiguration(editions: editions),
///     )
///
///     // ...
/// }
/// ```
///
/// The fluff is in another file, at ``fluffLocation``, which also decodes to this container.
///
/// ## Copies
/// An object may be a ``Copy`` of another, its parent, and so may fluff. Decoding with a ``DecodingConfiguration``
/// resolves every copy, or throws ``UnresolvedCopiesError`` when neither the file nor the configuration holds its
/// parent. No copy in the 5etools data has a parent in another file, so an empty configuration is enough. See
/// <doc:Parsing#Resolving-Copies> for more.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Objects: Encodable, Equatable, Hashable, Sendable {
    /// Collection of objects.
    @Init(label: "_")
    public var objects: [Object] = []

    /// Lore about objects, and images of them.
    public var fluff: [Fluff<Object>] = []

    /// Metadata.
    public var meta: Meta?
}

extension Objects: ExpressibleByArrayLiteral {
    /// Initialize ``objects`` from an array literal.
    public init(arrayLiteral elements: Object...) {
        self.init(elements)
    }
}

extension Objects: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.objects, location: location),
        .init(\.fluff, location: fluffLocation),
    ]

    /// Where the data file of the ``fluff`` is found.
    public static let fluffLocation: ContentLocation = .shared(path: "data/fluff-objects.json")

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: "data/objects.json")
}

extension Objects: CopyableContentContainer {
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
        case .object: configuration.objects.addParents(contents)
        case .objectFluff: configuration.fluff.addParents(contents)
        default: break
        }
    }
}
