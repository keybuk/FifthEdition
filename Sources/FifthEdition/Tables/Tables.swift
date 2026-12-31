//
//  Tables.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import MemberwiseInit

/// Tables.
///
/// Each table is parsed as a ``Table`` and available through the ``tables`` property.
///
/// ## Parsing
/// The collection of tables in the 5etools data can be obtained by parsing the file at ``location``. See <doc:Parsing>
/// for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Tables.location {
///     let tablesData = try Data(contentsOf: sourceURL.appending(path: path))
///     let tables = try decoder.decode(Tables.self, from: tablesData, configuration: editions)
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Tables: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/tables.json"

    /// Collection of tables.
    @Init(label: "_")
    public var tables: [Table]

    /// Metadata.
    public var meta: Meta?
}

extension Tables: ExpressibleByArrayLiteral {
    /// Initialize ``tables`` from an array literal.
    public init(arrayLiteral elements: Table...) {
        self.init(elements)
    }
}

extension Tables: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.tables)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
