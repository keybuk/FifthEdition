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
///
/// The text of each adventure is in a file of its own, at ``entriesPath(for:)``. Decode that file with the adventures
/// already parsed as the configuration, for a collection of the one adventure with its ``Adventure/entries``:
///
/// ```swift
/// let entriesURL = sourceURL.appending(path: Adventures.entriesPath(for: adventure))
/// let entriesData = try Data(contentsOf: entriesURL)
/// let adventuresWithEntries = try decoder.decode(Adventures.self, from: entriesData, configuration: adventures)
/// ```
@MemberwiseInit(.public)
public struct Adventures: Equatable, Hashable, Sendable {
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

extension Adventures: PublishedCorpusContainer {
    /// Returns the relative path, within the 5etools source archive, of the data file with the text of an adventure.
    /// - Parameter adventure: Adventure to find the text of.
    /// - Returns: The path, whether or not there is such a file.
    public static func entriesPath(for adventure: Adventure) -> String {
        // Lowercasing of identifier not localized.
        "data/adventure/adventure-\(adventure.id.lowercased()).json"
    }
}
