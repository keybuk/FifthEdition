//
//  TrapsAndHazards.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Traps and hazards.
///
/// Each trap is parsed as a ``Trap`` and available through the ``traps`` property, and each hazard as a ``Hazard``
/// through the ``hazards`` property. The lore and images of each are in the ``trapFluff`` and ``hazardFluff``
/// properties.
///
/// ## Parsing
/// The collection of traps and hazards in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = TrapsAndHazards.location {
///     let trapsAndHazardsData = try Data(contentsOf: sourceURL.appending(path: path))
///     let trapsAndHazards = try decoder.decode(
///         TrapsAndHazards.self,
///         from: trapsAndHazardsData,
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
public struct TrapsAndHazards: Encodable, Equatable, Hashable, Sendable {
    /// Collection of traps.
    public var traps: [Trap] = []

    /// Collection of hazards.
    public var hazards: [Hazard] = []

    /// Lore about traps, and images of them.
    public var trapFluff: [Fluff<Trap>] = []

    /// Lore about hazards, and images of them.
    public var hazardFluff: [Fluff<Hazard>] = []

    /// Metadata.
    public var meta: Meta?
}

extension TrapsAndHazards: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.traps, location: location),
        .init(\.hazards, location: location),
        .init(\.trapFluff, location: fluffLocation),
        .init(\.hazardFluff, location: fluffLocation),
    ]

    /// Where the data file of the ``trapFluff`` and ``hazardFluff`` is found.
    public static let fluffLocation: ContentLocation = .shared(path: "data/fluff-trapshazards.json")

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: "data/trapshazards.json")
}
