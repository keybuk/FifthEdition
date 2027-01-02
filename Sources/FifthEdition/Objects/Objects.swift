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
///     let objects = try decoder.decode(Objects.self, from: objectsData, configuration: editions)
///
///     // ...
/// }
/// ```
///
/// The fluff is in another file, at ``fluffLocation``, which also decodes to this container. Some of it may be a
/// ``Copy`` of other fluff in the same file.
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

extension Objects: PublishedContentContainer {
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
