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
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Items: Codable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/items.json"

    /// Collection of items.
    public var item: [Item] = []

    /// Collection of groups of items, such as the kinds of ioun stone.
    public var group: [Item] = []

    /// Metadata.
    public var meta: Meta?
}
