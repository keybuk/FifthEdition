//
//  Vehicles.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Vehicles, and the upgrades that can be made to them.
///
/// Each vehicle is parsed as a ``Vehicle`` and available through the ``vehicles`` property, and each upgrade as a
/// ``VehicleUpgrade`` through the ``upgrades`` property.
///
/// ## Parsing
/// The collection of vehicles in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Vehicles.location {
///     let vehiclesData = try Data(contentsOf: sourceURL.appending(path: path))
///     let vehicles = try decoder.decode(Vehicles.self, from: vehiclesData, configuration: editions)
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Vehicles: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/vehicles.json"

    /// Collection of vehicles.
    public var vehicles: [Vehicle] = []

    /// Collection of upgrades.
    public var upgrades: [VehicleUpgrade] = []

    /// Metadata.
    public var meta: Meta?
}

extension Vehicles: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.vehicles),
        .init(\.upgrades),
    ]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
