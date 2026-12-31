//
//  Deities.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import MemberwiseInit

/// Deities of every pantheon.
///
/// Each deity is parsed as a ``Deity`` and available through the ``deities`` property. Deities may share a name and
/// source, so index them by ``Deity/identifier`` rather than by their UID.
///
/// ## Parsing
/// The collection of deities in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Deities.location {
///     let deitiesData = try Data(contentsOf: sourceURL.appending(path: path))
///     let deities = try decoder.decode(
///         Deities.self,
///         from: deitiesData,
///         configuration: Deities.emptyConfiguration(editions: editions),
///     )
///
///     // ...
/// }
/// ```
///
/// ## Copies
/// A deity may be a ``Copy`` of another, its parent. Decoding with a ``CopyDecodingConfiguration`` resolves every copy,
/// or throws ``UnresolvedCopiesError`` when neither the file nor the configuration holds its parent. No copy in the
/// 5etools data has a parent in another file, so an empty configuration is enough. Decoding without one leaves out any
/// copy whose parent is not in the file. See <doc:Parsing#Resolving-Copies> for more.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Deities: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/deities.json"

    /// Collection of deities.
    @Init(label: "_")
    public var deities: [Deity]

    /// Metadata.
    public var meta: Meta?
}

extension Deities: ExpressibleByArrayLiteral {
    /// Initialize ``deities`` from an array literal.
    public init(arrayLiteral elements: Deity...) {
        self.init(elements)
    }
}

extension Deities: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.deities)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}

extension Deities: CopyableContentContainer {
    /// Returns a configuration that holds no parents or templates.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    /// - Returns: The configuration.
    public static func emptyConfiguration(editions: SourceEditions) -> CopyDecodingConfiguration<Deity> {
        CopyDecodingConfiguration<Deity>(editions: editions)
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
        to configuration: inout CopyDecodingConfiguration<Deity>,
    ) {
        guard entity == .deity else { return }
        configuration.addParents(contents)
    }
}
