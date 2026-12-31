//
//  Senses.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import MemberwiseInit

/// Rules for senses.
///
/// Rules for senses are parsed as ``Sense/Rules`` and available through the ``senses`` property.
///
/// ## Parsing
/// The collection of rules for senses in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Senses.location {
///     let sensesData = try Data(contentsOf: sourceURL.appending(path: path))
///     let senses = try decoder.decode(Senses.self, from: sensesData, configuration: editions)
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Senses: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/senses.json"

    /// Collection of rules for senses.
    @Init(label: "_")
    public var senses: [Sense.Rules]

    /// Metadata.
    public var meta: Meta?
}

extension Senses: ExpressibleByArrayLiteral {
    /// Initialize ``senses`` from an array literal.
    public init(arrayLiteral elements: Sense.Rules...) {
        self.init(elements)
    }
}

extension Senses: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.senses)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
