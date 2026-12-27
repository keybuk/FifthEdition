//
//  BastionFacilities.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Facilities of bastions.
///
/// Each is parsed as a ``BastionFacility`` and available through the ``facilities`` property.
///
/// ## Parsing
/// The collection of facilities in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = BastionFacilities.location {
///     let facilitiesData = try Data(contentsOf: sourceURL.appending(path: path))
///     let facilities = try decoder.decode(BastionFacilities.self, from: facilitiesData)
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct BastionFacilities: Codable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/bastions.json"

    /// Collection of facilities.
    public var facilities: [BastionFacility]

    /// Metadata.
    public var meta: Meta?
}

extension BastionFacilities: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.facilities),
    ]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
