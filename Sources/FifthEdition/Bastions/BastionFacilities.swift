//
//  BastionFacilities.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Facilities of bastions.
///
/// Each is parsed as a ``BastionFacility`` and available through the ``facilities`` property. The lore and
/// images of facilities are in the ``fluff`` property.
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
///     let facilities = try decoder.decode(
///         BastionFacilities.self,
///         from: facilitiesData,
///         configuration: BastionFacilities.emptyConfiguration(editions: editions),
///     )
///
///     // ...
/// }
/// ```
///
/// The fluff is in another file, at ``fluffLocation``, which also decodes to this container.
///
/// ## Copies
/// A facility may be a ``Copy`` of another, its parent, and so may fluff. Decoding with a ``DecodingConfiguration``
/// resolves every copy, or throws ``UnresolvedCopiesError`` when neither the file nor the configuration holds its
/// parent. Nothing in the 5etools data is a copy, so an empty configuration is enough. See
/// <doc:Parsing#Resolving-Copies> for more.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct BastionFacilities: Encodable, Equatable, Hashable, Sendable {
    /// Collection of facilities.
    public var facilities: [BastionFacility] = []

    /// Lore about facilities, and images of them.
    public var fluff: [Fluff<BastionFacility>] = []

    /// Metadata.
    public var meta: Meta?
}

extension BastionFacilities: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.facilities, location: location),
        .init(\.fluff, location: fluffLocation),
    ]

    /// Where the data file of the ``fluff`` is found.
    public static let fluffLocation: ContentLocation = .shared(path: "data/fluff-bastions.json")

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: "data/bastions.json")
}

extension BastionFacilities: CopyableContentContainer {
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
        case .bastionFacility: configuration.facilities.addParents(contents)
        case .bastionFacilityFluff: configuration.fluff.addParents(contents)
        default: break
        }
    }
}
