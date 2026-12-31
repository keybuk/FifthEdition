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
/// ``groups`` property.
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
/// ## Copies
/// An item may be a ``Copy`` of another, its parent. Decoding with a ``DecodingConfiguration`` resolves every copy, or
/// throws ``UnresolvedCopiesError`` when neither the file nor the configuration holds its parent. No copy in the
/// 5etools data has a parent in another file, so an empty configuration is enough. Decoding without one leaves out any
/// copy whose parent is not in the file. See <doc:Parsing#Resolving-Copies> for more.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Items: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/items.json"

    /// Collection of items.
    public var items: [Item] = []

    /// Collection of groups of items, such as the kinds of ioun stone.
    public var groups: [Item] = []

    /// Metadata.
    public var meta: Meta?
}

extension Items: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.items),
        .init(\.groups, entity: .itemGroup),
    ]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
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
        default: break
        }
    }
}
