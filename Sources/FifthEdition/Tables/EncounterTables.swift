//
//  EncounterTables.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Tables of encounters.
///
/// Each group of tables is parsed as an ``EncounterTableGroup`` and available through the ``groups`` property.
///
/// ## Parsing
/// The collection of encounter tables in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = EncounterTables.location {
///     let tablesData = try Data(contentsOf: sourceURL.appending(path: path))
///     let tables = try decoder.decode(EncounterTables.self, from: tablesData, configuration: editions)
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct EncounterTables: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/encounters.json"

    /// Collection of groups of tables.
    @Init(label: "_")
    public var groups: [EncounterTableGroup]

    /// Metadata.
    public var meta: Meta?
}

extension EncounterTables: ExpressibleByArrayLiteral {
    /// Initialize ``groups`` from an array literal.
    public init(arrayLiteral elements: EncounterTableGroup...) {
        self.init(elements)
    }
}

extension EncounterTables: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.groups)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
