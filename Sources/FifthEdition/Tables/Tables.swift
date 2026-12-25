//
//  Tables.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import MemberwiseInit

/// Tables.
///
/// Each table is parsed as a ``Table`` and available through the ``table`` property.
///
/// ## Parsing
/// The collection of tables in the 5etools data can be obtained by parsing ``jsonPath``.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// let tablesURL = sourceURL.appending(path: Tables.jsonPath)
/// let tablesData = try Data(contentsOf: tablesURL)
/// let tables = try decoder.decode(Tables.self, from: tablesData)
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Tables: Codable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/tables.json"

    /// Collection of tables.
    @Init(label: "_")
    public var table: [Table]

    /// Metadata.
    public var meta: Meta?
}

extension Tables: ExpressibleByArrayLiteral {
    /// Initialize ``table`` from an array literal.
    public init(arrayLiteral elements: Table...) {
        self.init(elements)
    }
}

extension Tables: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.table)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
