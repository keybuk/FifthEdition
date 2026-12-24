//
//  Feats.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Feats.
///
/// Each feat is parsed as a ``Feat`` and available through the ``feat`` property.
///
/// ## Parsing
/// The collection of feats in the 5etools data can be obtained by parsing ``jsonPath``.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// let featsURL = sourceURL.appending(path: Feats.jsonPath)
/// let featsData = try Data(contentsOf: featsURL)
/// let feats = try decoder.decode(Feats.self, from: featsData)
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Feats: Codable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/feats.json"

    /// Collection of feats.
    @Init(label: "_")
    public var feat: [Feat]

    /// Metadata.
    public var meta: Meta?
}

extension Feats: ExpressibleByArrayLiteral {
    /// Initialize ``feat`` from an array literal.
    public init(arrayLiteral elements: Feat...) {
        self.init(elements)
    }
}
