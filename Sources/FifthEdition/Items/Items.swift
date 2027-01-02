//
//  Items.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Items, such as weapons, potions and wagons.
///
/// Each item is parsed as an ``Item`` and available through the ``items`` property. Groups of items are in the
/// ``groups`` property. The lore and images of both, and of mundane items and magic variants, are in the ``fluff``
/// property.
///
/// ## Parsing
/// The collection of items in the 5etools data can be obtained by parsing the file at ``location``. See <doc:Parsing>
/// for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Items.location {
///     let itemsData = try Data(contentsOf: sourceURL.appending(path: path))
///     let items = try decoder.decode(
///         Items.self,
///         from: itemsData,
///         configuration: Items.emptyConfiguration(editions: editions),
///     )
///
///     // ...
/// }
/// ```
///
/// The fluff is in another file, at ``fluffLocation``, which also decodes to this container.
///
/// ## Copies
/// An item may be a ``Copy`` of another, its parent, and so may fluff. Decoding with a ``DecodingConfiguration``
/// resolves every copy, or throws ``UnresolvedCopiesError`` when neither the file nor the configuration holds its
/// parent. No copy in the 5etools data has a parent in another file, so an empty configuration is enough. See
/// <doc:Parsing#Resolving-Copies> for more.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Items: Encodable, Equatable, Hashable, Sendable {
    /// Collection of items.
    public var items: [Item] = []

    /// Collection of groups of items, such as the kinds of ioun stone.
    public var groups: [Item] = []

    /// Lore about items, and images of them.
    public var fluff: [Fluff<Item>] = []

    /// Metadata.
    public var meta: Meta?
}

extension Items: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.items, location: location),
        .init(\.groups, entity: .itemGroup, location: location),
        .init(\.fluff, location: fluffLocation),
    ]

    /// Where the data file of the ``fluff`` is found.
    public static let fluffLocation: ContentLocation = .shared(path: "data/fluff-items.json")

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: "data/items.json")
}

extension Items: CopyableContentContainer {
    /// Returns a configuration that holds no parents or templates.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    /// - Returns: The configuration.
    public static func emptyConfiguration(editions: SourceEditions) -> DecodingConfiguration {
        DecodingConfiguration(editions: editions)
    }

    /// Adds content to the parents that a configuration holds.
    ///
    /// The configuration keeps any parent that it already holds with the same identity. Content of a kind that the
    /// container doesn't hold is ignored.
    ///
    /// - Parameters:
    ///   - contents: Content that copies may start from.
    ///   - entity: Kind of the content, as given by one of the ``collections``.
    ///   - configuration: Configuration to add to.
    public static func addParents(
        _ contents: [any CodableContent],
        of entity: Entity,
        to configuration: inout DecodingConfiguration,
    ) {
        switch entity {
        case .item: configuration.items.addParents(contents)
        case .itemGroup: configuration.groups.addParents(contents)
        case .itemFluff: configuration.fluff.addParents(contents)
        default: break
        }
    }
}
