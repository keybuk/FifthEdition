//
//  Taxonomy.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Species of characters, and their subspecies.
///
/// Each species is parsed as a ``Species`` and available through the ``species`` property, and each subspecies as a
/// ``Subspecies`` through the ``subspecies`` property.
///
/// ## Parsing
/// The collection of species in the 5etools data can be obtained by parsing ``jsonPath``.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// let taxonomyURL = sourceURL.appending(path: Taxonomy.jsonPath)
/// let taxonomyData = try Data(contentsOf: taxonomyURL)
/// let taxonomy = try decoder.decode(Taxonomy.self, from: taxonomyData)
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Taxonomy: Codable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/races.json"

    /// Collection of species.
    public var species: [Species] = []

    /// Collection of subspecies.
    public var subspecies: [Subspecies] = []

    /// Metadata.
    public var meta: Meta?
}
