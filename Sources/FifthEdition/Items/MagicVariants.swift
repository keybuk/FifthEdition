//
//  MagicVariants.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Magic variants of mundane items.
///
/// Each variant is parsed as a ``MagicVariant`` and available through the ``variant`` property.
///
/// ## Parsing
/// The collection of magic variants in the 5etools data can be obtained by parsing ``jsonPath``.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// let magicVariantsURL = sourceURL.appending(path: MagicVariants.jsonPath)
/// let magicVariantsData = try Data(contentsOf: magicVariantsURL)
/// let magicVariants = try decoder.decode(MagicVariants.self, from: magicVariantsData)
/// ```
///
/// ## Copies
/// A magic variant may be a ``Copy`` of another, its parent. Decoding resolves each copy whose parent is in the same
/// file, and leaves out any whose parent is not. To resolve those too, decode with a ``CopyDecodingConfiguration`` that
/// holds the parents; decoding then throws ``UnresolvedCopiesError`` when one is missing.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct MagicVariants: Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/magicvariants.json"

    /// Collection of magic variants.
    @Init(label: "_")
    public var variant: [MagicVariant]

    /// Tables of treasure that items with magic are in, by the identifiers of the items.
    public var lootTables: [UID: Set<UID>] = [:]

    /// Metadata.
    public var meta: Meta?
}

extension MagicVariants: ExpressibleByArrayLiteral {
    /// Initialize ``variant`` from an array literal.
    public init(arrayLiteral elements: MagicVariant...) {
        self.init(elements)
    }
}

extension MagicVariants: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.variant)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
