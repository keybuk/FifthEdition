//
//  Psionics.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import MemberwiseInit

/// Psionic talents and disciplines.
///
/// Each is parsed as a ``Psionic`` and available through the ``psionics`` property.
///
/// ## Parsing
/// The collection of psionics in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Psionics.location {
///     let psionicsData = try Data(contentsOf: sourceURL.appending(path: path))
///     let psionics = try decoder.decode(Psionics.self, from: psionicsData)
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Psionics: Codable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/psionics.json"

    /// Collection of psionics.
    public var psionics: [Psionic]

    /// Metadata.
    public var meta: Meta?
}

extension Psionics: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.psionics),
    ]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
