//
//  Backgrounds.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Backgrounds of characters.
///
/// Each background is parsed as a ``Background`` and available through the ``background`` property.
///
/// ## Parsing
/// The collection of backgrounds in the 5etools data can be obtained by parsing ``jsonPath``.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// let backgroundsURL = sourceURL.appending(path: Backgrounds.jsonPath)
/// let backgroundsData = try Data(contentsOf: backgroundsURL)
/// let backgrounds = try decoder.decode(Backgrounds.self, from: backgroundsData)
/// ```
///
/// ## Copies
/// A background may be a ``Copy`` of another, its parent. Decoding resolves each copy whose parent is in the same
/// file, and leaves out any whose parent is not. To resolve those too, decode with a ``CopyDecodingConfiguration``
/// that holds the parents; decoding then throws ``UnresolvedCopiesError`` when one is missing.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Backgrounds: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/backgrounds.json"

    /// Collection of backgrounds.
    @Init(label: "_")
    public var background: [Background]

    /// Metadata.
    public var meta: Meta?
}

extension Backgrounds: ExpressibleByArrayLiteral {
    /// Initialize ``background`` from an array literal.
    public init(arrayLiteral elements: Background...) {
        self.init(elements)
    }
}

extension Backgrounds: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.background)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
