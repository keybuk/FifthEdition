//
//  Rewards.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Supernatural rewards, such as blessings and charms.
///
/// Each is parsed as a ``Reward`` and available through the ``rewards`` property.
///
/// ## Parsing
/// The collection of rewards in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Rewards.location {
///     let rewardsData = try Data(contentsOf: sourceURL.appending(path: path))
///     let rewards = try decoder.decode(
///         Rewards.self,
///         from: rewardsData,
///         configuration: Rewards.emptyConfiguration(editions: editions),
///     )
///
///     // ...
/// }
/// ```
///
/// ## Copies
/// A reward may be a ``Copy`` of another, its parent. Decoding with a ``CopyDecodingConfiguration`` resolves every
/// copy, or throws ``UnresolvedCopiesError`` when neither the file nor the configuration holds its parent. Nothing in
/// the 5etools data is a copy, so an empty configuration is enough. Decoding without one leaves out any copy whose
/// parent is not in the file. See <doc:Parsing#Resolving-Copies> for more.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Rewards: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/rewards.json"

    /// Collection of rewards.
    public var rewards: [Reward]

    /// Metadata.
    public var meta: Meta?
}

extension Rewards: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.rewards),
    ]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}

extension Rewards: CopyableContentContainer {
    /// Returns a configuration that holds no parents or templates.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    /// - Returns: The configuration.
    public static func emptyConfiguration(editions: SourceEditions) -> CopyDecodingConfiguration<Reward> {
        CopyDecodingConfiguration<Reward>(editions: editions)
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
        to configuration: inout CopyDecodingConfiguration<Reward>,
    ) {
        guard entity == .reward else { return }
        configuration.addParents(contents)
    }
}
