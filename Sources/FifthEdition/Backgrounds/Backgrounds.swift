//
//  Backgrounds.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Backgrounds of characters.
///
/// Each background is parsed as a ``Background`` and available through the ``backgrounds`` property. The lore and
/// images of backgrounds are in the ``fluff`` property.
///
/// ## Parsing
/// The collection of backgrounds in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Backgrounds.location {
///     let backgroundsData = try Data(contentsOf: sourceURL.appending(path: path))
///     let backgrounds = try decoder.decode(
///         Backgrounds.self,
///         from: backgroundsData,
///         configuration: Backgrounds.emptyConfiguration(editions: editions),
///     )
///
///     // ...
/// }
/// ```
///
/// The fluff is in another file, at ``fluffLocation``, which also decodes to this container.
///
/// ## Copies
/// A background may be a ``Copy`` of another, its parent, and so may fluff. Decoding with a ``DecodingConfiguration``
/// resolves every copy, or throws ``UnresolvedCopiesError`` when neither the file nor the configuration holds its
/// parent. No copy in the 5etools data has a parent in another file, so an empty configuration is enough. See
/// <doc:Parsing#Resolving-Copies> for more.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Backgrounds: Encodable, Equatable, Hashable, Sendable {
    /// Collection of backgrounds.
    @Init(label: "_")
    public var backgrounds: [Background] = []

    /// Lore about backgrounds, and images of them.
    public var fluff: [Fluff<Background>] = []

    /// Metadata.
    public var meta: Meta?
}

extension Backgrounds: ExpressibleByArrayLiteral {
    /// Initialize ``backgrounds`` from an array literal.
    public init(arrayLiteral elements: Background...) {
        self.init(elements)
    }
}

extension Backgrounds: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.backgrounds, location: location),
        .init(\.fluff, location: fluffLocation),
    ]

    /// Where the data file of the ``fluff`` is found.
    public static let fluffLocation: ContentLocation = .shared(path: "data/fluff-backgrounds.json")

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: "data/backgrounds.json")
}

extension Backgrounds: CopyableContentContainer {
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
        case .background: configuration.backgrounds.addParents(contents)
        case .backgroundFluff: configuration.fluff.addParents(contents)
        default: break
        }
    }
}
