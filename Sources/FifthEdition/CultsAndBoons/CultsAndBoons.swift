//
//  CultsAndBoons.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import MemberwiseInit

/// Cults, and the boons that sinister powers grant.
///
/// Each cult is parsed as a ``Cult`` and available through the ``cults`` property, and each boon as a ``Boon`` through
/// the ``boons`` property.
///
/// ## Parsing
/// The collection of cults and boons in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = CultsAndBoons.location {
///     let cultsAndBoonsData = try Data(contentsOf: sourceURL.appending(path: path))
///     let cultsAndBoons = try decoder.decode(
///         CultsAndBoons.self,
///         from: cultsAndBoonsData,
///         configuration: CultsAndBoons.emptyConfiguration(editions: editions),
///     )
///
///     // ...
/// }
/// ```
///
/// ## Copies
/// A cult or boon may be a ``Copy`` of another, its parent. Decoding with a ``DecodingConfiguration`` resolves every
/// copy, or throws ``UnresolvedCopiesError`` when neither the file nor the configuration holds its parent. Nothing in
/// the 5etools data is a copy, so an empty configuration is enough. Decoding without one leaves out any copy whose
/// parent is not in the file. See <doc:Parsing#Resolving-Copies> for more.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct CultsAndBoons: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/cultsboons.json"

    /// Collection of cults.
    public var cults: [Cult] = []

    /// Collection of boons.
    public var boons: [Boon] = []

    /// Metadata.
    public var meta: Meta?
}

extension CultsAndBoons: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.cults),
        .init(\.boons),
    ]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}

extension CultsAndBoons: CopyableContentContainer {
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
        case .cult: configuration.cults.addParents(contents)
        case .boon: configuration.boons.addParents(contents)
        default: break
        }
    }
}
