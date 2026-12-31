//
//  NameTables.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Tables of names.
///
/// Each group of tables is parsed as a ``NameTableGroup`` and available through the ``groups`` property.
///
/// ## Parsing
/// The collection of name tables in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = NameTables.location {
///     let tablesData = try Data(contentsOf: sourceURL.appending(path: path))
///     let tables = try decoder.decode(NameTables.self, from: tablesData, configuration: editions)
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct NameTables: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/names.json"

    /// Collection of groups of tables.
    @Init(label: "_")
    public var groups: [NameTableGroup]

    /// Metadata.
    public var meta: Meta?
}

extension NameTables: ExpressibleByArrayLiteral {
    /// Initialize ``groups`` from an array literal.
    public init(arrayLiteral elements: NameTableGroup...) {
        self.init(elements)
    }
}

extension NameTables: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.groups)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
