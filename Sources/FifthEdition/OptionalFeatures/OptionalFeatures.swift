//
//  OptionalFeatures.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Optional features of classes and subclasses.
///
/// Each optional feature is parsed as an ``OptionalFeature`` and available through the ``optionalFeatures``
/// property. The lore and images of optional features are in the ``fluff`` property.
///
/// ## Parsing
/// The collection of optional features in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = OptionalFeatures.location {
///     let optionalFeaturesData = try Data(contentsOf: sourceURL.appending(path: path))
///     let optionalFeatures = try decoder.decode(
///         OptionalFeatures.self,
///         from: optionalFeaturesData,
///         configuration: editions,
///     )
///
///     // ...
/// }
/// ```
///
/// The fluff is in another file, at ``fluffLocation``, which also decodes to this container. Some of it may be a
/// ``Copy`` of other fluff in the same file.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct OptionalFeatures: Encodable, Equatable, Hashable, Sendable {
    /// Collection of optional features.
    @Init(label: "_")
    public var optionalFeatures: [OptionalFeature] = []

    /// Lore about optional features, and images of them.
    public var fluff: [Fluff<OptionalFeature>] = []

    /// Metadata.
    public var meta: Meta?
}

extension OptionalFeatures: ExpressibleByArrayLiteral {
    /// Initialize ``optionalFeatures`` from an array literal.
    public init(arrayLiteral elements: OptionalFeature...) {
        self.init(elements)
    }
}

extension OptionalFeatures: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.optionalFeatures, location: location),
        .init(\.fluff, location: fluffLocation),
    ]

    /// Where the data file of the ``fluff`` is found.
    public static let fluffLocation: ContentLocation = .shared(path: "data/fluff-optionalfeatures.json")

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: "data/optionalfeatures.json")
}
