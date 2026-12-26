//
//  Adventures.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 4/11/26.
//

import MemberwiseInit

/// Adventures.
///
/// Each adventure is parsed as an ``Adventure`` and available through the ``adventures`` property.
///
/// ## Parsing
/// The collection of adventures in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Adventures.location {
///     let adventuresData = try Data(contentsOf: sourceURL.appending(path: path))
///     let adventures = try decoder.decode(Adventures.self, from: adventuresData)
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public)
public struct Adventures: Codable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/adventures.json"

    /// Collection of adventures.
    @Init(label: "_")
    public var adventures: [Adventure] = []
}

extension Adventures: ExpressibleByArrayLiteral {
    /// Initialize ``adventures`` from an array literal.
    public init(arrayLiteral elements: Adventure...) {
        self.init(elements)
    }
}

extension Adventures: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.adventures)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
