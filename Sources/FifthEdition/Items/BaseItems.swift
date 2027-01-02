//
//  BaseItems.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Mundane items that magic ones are made from, and the rules that items refer to.
///
/// Each item is parsed as an ``Item`` and available through the ``items`` property, and each other property has the
/// rules that an item names by an identifier.
///
/// ## Parsing
/// The collection of mundane items in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = BaseItems.location {
///     let baseItemsData = try Data(contentsOf: sourceURL.appending(path: path))
///     let baseItems = try decoder.decode(BaseItems.self, from: baseItemsData, configuration: editions)
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct BaseItems: Encodable, Equatable, Hashable, Sendable {
    /// Collection of mundane items.
    public var items: [Item] = []

    /// Collection of rules for properties.
    public var properties: [ItemProperty.Rules] = []

    /// Collection of rules for types.
    public var types: [ItemType.Rules] = []

    /// Collection of text to add to the items of a type.
    public var typeAdditions: [ItemType.AdditionalRules] = []

    /// Collection of text that several items share.
    public var entries: [ItemEntry] = []

    /// Collection of rules for mastery properties.
    public var masteries: [ItemMastery.Rules] = []

    /// Metadata.
    public var meta: Meta?
}

extension BaseItems: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.items, entity: .baseItem, location: location),
        .init(\.properties, location: location),
        .init(\.types, location: location),
        .init(\.typeAdditions, location: location),
        .init(\.entries, location: location),
        .init(\.masteries, location: location),
    ]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: "data/items-base.json")
}
