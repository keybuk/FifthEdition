//
//  Feats.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Feats.
///
/// Each feat is parsed as a ``Feat`` and available through the ``feats`` property.
///
/// ## Parsing
/// The collection of feats in the 5etools data can be obtained by parsing the file at ``location``. See <doc:Parsing>
/// for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Feats.location {
///     let featsData = try Data(contentsOf: sourceURL.appending(path: path))
///     let feats = try decoder.decode(
///         Feats.self,
///         from: featsData,
///         configuration: Feats.emptyConfiguration(editions: editions),
///     )
///
///     // ...
/// }
/// ```
///
/// ## Copies
/// A feat may be a ``Copy`` of another, its parent. Decoding with a ``CopyDecodingConfiguration`` resolves every copy,
/// or throws ``UnresolvedCopiesError`` when neither the file nor the configuration holds its parent. No copy in the
/// 5etools data has a parent in another file, so an empty configuration is enough. Decoding without one leaves out any
/// copy whose parent is not in the file. See <doc:Parsing#Resolving-Copies> for more.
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
    public var feats: [Feat]

    /// Metadata.
    public var meta: Meta?
}

extension Feats: ExpressibleByArrayLiteral {
    /// Initialize ``feats`` from an array literal.
    public init(arrayLiteral elements: Feat...) {
        self.init(elements)
    }
}

extension Feats: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.feats)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}

extension Feats: CopyableContentContainer {
    /// Returns a configuration that holds no parents or templates.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    /// - Returns: The configuration.
    public static func emptyConfiguration(editions: SourceEditions) -> CopyDecodingConfiguration<Feat> {
        CopyDecodingConfiguration<Feat>(editions: editions)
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
        to configuration: inout CopyDecodingConfiguration<Feat>,
    ) {
        guard entity == .feat else { return }
        configuration.addParents(contents)
    }
}
