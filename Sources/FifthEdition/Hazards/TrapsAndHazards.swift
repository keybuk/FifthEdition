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
/// through the ``hazards`` property.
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
///     let trapsAndHazards = try decoder.decode(TrapsAndHazards.self, from: trapsAndHazardsData, configuration:
/// editions)
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct TrapsAndHazards: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/trapshazards.json"

    /// Collection of traps.
    public var traps: [Trap] = []

    /// Collection of hazards.
    public var hazards: [Hazard] = []

    /// Metadata.
    public var meta: Meta?
}

extension TrapsAndHazards: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.traps),
        .init(\.hazards),
    ]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
