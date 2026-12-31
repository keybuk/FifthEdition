//
//  Rules.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import MemberwiseInit

/// Rules of the game.
///
/// Each rule is parsed as a ``Rule`` and available through the ``rules`` property.
///
/// ## Parsing
/// The collection of rules in the 5etools data can be obtained by parsing the file at ``location``. See <doc:Parsing>
/// for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Rules.location {
///     let rulesData = try Data(contentsOf: sourceURL.appending(path: path))
///     let rules = try decoder.decode(Rules.self, from: rulesData, configuration: editions)
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Rules: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/variantrules.json"

    /// Collection of rules.
    @Init(label: "_")
    public var rules: [Rule]

    /// Metadata.
    public var meta: Meta?
}

extension Rules: ExpressibleByArrayLiteral {
    /// Initialize ``rules`` from an array literal.
    public init(arrayLiteral elements: Rule...) {
        self.init(elements)
    }
}

extension Rules: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.rules)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
