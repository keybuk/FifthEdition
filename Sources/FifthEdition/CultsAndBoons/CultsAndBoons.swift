//
//  CultsAndBoons.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import MemberwiseInit

/// Cults, and the boons that sinister powers grant.
///
/// Each cult is parsed as a ``Cult`` and available through the ``cults`` property, and each boon as a ``Boon`` through
/// the ``boons`` property.
///
/// ## Parsing
/// The collection of cults and boons in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = CultsAndBoons.location {
///     let cultsAndBoonsData = try Data(contentsOf: sourceURL.appending(path: path))
///     let cultsAndBoons = try decoder.decode(CultsAndBoons.self, from: cultsAndBoonsData)
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct CultsAndBoons: Codable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/cultsboons.json"

    /// Collection of cults.
    public var cults: [Cult] = []

    /// Collection of boons.
    public var boons: [Boon] = []

    /// Metadata.
    public var meta: Meta?
}

extension CultsAndBoons: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.cults),
        .init(\.boons),
    ]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
