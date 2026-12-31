//
//  Decks.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Decks, and the cards in them.
///
/// Each deck is parsed as a ``Deck`` and available through the ``decks`` property, and each card as a ``Card`` through
/// the ``cards`` property. A deck has the ``Card/Identifier`` of each of its cards, and cards may share a name and
/// source, so index them by ``Card/identifier`` rather than by their UID.
///
/// ## Parsing
/// The collection of decks and cards in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Decks.location {
///     let decksData = try Data(contentsOf: sourceURL.appending(path: path))
///     let decks = try decoder.decode(
///         Decks.self,
///         from: decksData,
///         configuration: Decks.emptyConfiguration(editions: editions),
///     )
///
///     // ...
/// }
/// ```
///
/// ## Copies
/// A deck or card may be a ``Copy`` of another, its parent. Decoding with a ``DecodingConfiguration`` resolves every
/// copy, or throws ``UnresolvedCopiesError`` when neither the file nor the configuration holds its parent. No copy in
/// the 5etools data has a parent in another file, so an empty configuration is enough. Decoding without one leaves out
/// any copy whose parent is not in the file. See <doc:Parsing#Resolving-Copies> for more.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Decks: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/decks.json"

    /// Collection of decks.
    public var decks: [Deck] = []

    /// Collection of cards.
    public var cards: [Card] = []

    /// Metadata.
    public var meta: Meta?
}

extension Decks: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.decks),
        .init(\.cards),
    ]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}

extension Decks: CopyableContentContainer {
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
        case .deck: configuration.decks.addParents(contents)
        case .card: configuration.cards.addParents(contents)
        default: break
        }
    }
}
