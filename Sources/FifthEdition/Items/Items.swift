//
//  Items.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Items, such as weapons, potions and wagons.
///
/// Each item is parsed as an ``Item`` and available through the ``item`` property. Groups of items are in the
/// ``group`` property.
///
/// ## Parsing
/// The collection of items in the 5etools data can be obtained by parsing ``jsonPath``.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// let itemsURL = sourceURL.appending(path: Items.jsonPath)
/// let itemsData = try Data(contentsOf: itemsURL)
/// let items = try decoder.decode(Items.self, from: itemsData)
/// ```
///
/// ## Copies
/// An item may be a ``Copy`` of another, its parent. Decoding resolves each copy whose parent is in the same file,
/// and leaves out any whose parent is not. To resolve those too, decode with a ``CopyDecodingConfiguration`` that
/// holds the parents; decoding then throws ``UnresolvedCopiesError`` when one is missing.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Items: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/items.json"

    /// Collection of items.
    public var item: [Item] = []

    /// Collection of groups of items, such as the kinds of ioun stone.
    public var group: [Item] = []

    /// Metadata.
    public var meta: Meta?
}

extension Items: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.item),
        .init(\.group, entity: .itemGroup),
    ]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
