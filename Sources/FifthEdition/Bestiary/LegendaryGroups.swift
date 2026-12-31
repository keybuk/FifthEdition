//
//  LegendaryGroups.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Legendary groups of creatures.
///
/// Each legendary group is parsed as a ``LegendaryGroup`` and available through the ``legendaryGroups`` property.
///
/// ## Parsing
/// The collection of legendary groups in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// The configuration holds the templates that the versions need, and is described below.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = LegendaryGroups.location {
///     let legendaryGroupsData = try Data(contentsOf: sourceURL.appending(path: path))
///     let legendaryGroups = try decoder.decode(
///         LegendaryGroups.self,
///         from: legendaryGroupsData,
///         configuration: configuration,
///     )
///
///     // ...
/// }
/// ```
///
/// ## Copies
/// A legendary group may be a ``Copy`` of another, its parent. Decoding with a ``CopyDecodingConfiguration`` resolves
/// every copy, or throws ``UnresolvedCopiesError`` when neither the file nor the configuration holds its parent.
/// Decoding without a configuration leaves out any copy whose parent is not in the file. See
/// <doc:Parsing#Resolving-Copies> for more.
///
/// ## Versions
/// A legendary group may have versions, such as the lair of each kind of dragon once it is a shadow dragon. Each is a
/// complete legendary group, and follows the one that it is a version of.
///
/// The versions in the 5etools data apply templates from ``CreatureTemplates``, which the configuration has to hold.
/// Decoding without a configuration leaves the versions out:
///
/// ```swift
/// if case let .shared(path) = CreatureTemplates.location {
///     let templatesData = try Data(contentsOf: sourceURL.appending(path: path))
///     let templates = try decoder.decode(
///         CreatureTemplates.self,
///         from: templatesData,
///         configuration: editions,
///     )
///
///     configuration = CopyDecodingConfiguration<LegendaryGroup>(
///         templates: templates.legendaryGroupTemplates.reduce(into: [:]) { $0[$1.uid] = $1 },
///         editions: editions,
///     )
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct LegendaryGroups: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/bestiary/legendarygroups.json"

    /// Collection of legendary groups.
    @Init(label: "_")
    public var legendaryGroups: [LegendaryGroup]

    /// Metadata.
    public var meta: Meta?
}

extension LegendaryGroups: ExpressibleByArrayLiteral {
    /// Initialize ``legendaryGroups`` from an array literal.
    public init(arrayLiteral elements: LegendaryGroup...) {
        self.init(elements)
    }
}

extension LegendaryGroups: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.legendaryGroups)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}

extension LegendaryGroups: CopyableContentContainer {
    /// Returns a configuration that holds no parents or templates.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    /// - Returns: The configuration.
    public static func emptyConfiguration(editions: SourceEditions) -> CopyDecodingConfiguration<LegendaryGroup> {
        CopyDecodingConfiguration<LegendaryGroup>(editions: editions)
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
        to configuration: inout CopyDecodingConfiguration<LegendaryGroup>,
    ) {
        guard entity == .legendaryGroup else { return }
        configuration.addParents(contents)
    }
}
