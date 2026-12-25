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
///
/// ## Copies
/// A feat may be a ``Copy`` of another, its parent. Decoding resolves each copy whose parent is in the same file, and
/// leaves out any whose parent is not. To resolve those too, decode with a ``CopyDecodingConfiguration`` that holds the
/// parents; decoding then throws ``UnresolvedCopiesError`` when one is missing.
///
/// ## Versions
/// A feat may have versions, such as Magic Initiate for each spell list. Each is a complete feat, and follows the feat
/// that it is a version of.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Feats: Encodable, Equatable, Hashable, Sendable {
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

extension Feats: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.feat)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
