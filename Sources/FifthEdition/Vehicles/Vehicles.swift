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
/// ``VehicleUpgrade`` through the ``upgrades`` property. The lore and images of vehicles are in the ``fluff`` property.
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
///
/// The fluff is in another file, at ``fluffLocation``, which also decodes to this container. Some of it may be a
/// ``Copy`` of other fluff in the same file.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Vehicles: Encodable, Equatable, Hashable, Sendable {
    /// Collection of vehicles.
    public var vehicles: [Vehicle] = []

    /// Collection of upgrades.
    public var upgrades: [VehicleUpgrade] = []

    /// Lore about vehicles, and images of them.
    public var fluff: [Fluff<Vehicle>] = []

    /// Metadata.
    public var meta: Meta?
}

extension Vehicles: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.vehicles, location: location),
        .init(\.upgrades, location: location),
        .init(\.fluff, location: fluffLocation),
    ]

    /// Where the data file of the ``fluff`` is found.
    public static let fluffLocation: ContentLocation = .shared(path: "data/fluff-vehicles.json")

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: "data/vehicles.json")
}
