//
//  LegendaryGroups.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Legendary groups of creatures.
///
/// Each legendary group is parsed as a ``LegendaryGroup`` and available through the ``legendaryGroup`` property.
///
/// ## Parsing
/// The collection of legendary groups in the 5etools data can be obtained by parsing ``jsonPath``.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// let legendaryGroupsURL = sourceURL.appending(path: LegendaryGroups.jsonPath)
/// let legendaryGroupsData = try Data(contentsOf: legendaryGroupsURL)
/// let legendaryGroups = try decoder.decode(LegendaryGroups.self, from: legendaryGroupsData)
/// ```
///
/// ## Copies
/// A legendary group may be a ``Copy`` of another, its parent. Decoding resolves each copy whose parent is in the
/// same file, and leaves out any whose parent is not. To resolve those too, decode with a
/// ``CopyDecodingConfiguration`` that holds the parents; decoding then throws ``UnresolvedCopiesError`` when one is
/// missing.
///
/// ## Versions
/// A legendary group may have versions, such as the lair of each kind of dragon once it is a shadow dragon. Each is a
/// complete legendary group, and follows the one that it is a version of.
///
/// The versions in the 5etools data apply templates, so decoding leaves them out unless the configuration holds those:
///
/// ```swift
/// let templatesURL = sourceURL.appending(path: CreatureTemplates.jsonPath)
/// let templates = try decoder.decode(CreatureTemplates.self, from: Data(contentsOf: templatesURL))
///
/// let configuration = CopyDecodingConfiguration<LegendaryGroup>(
///     templates: templates.legendaryGroupTemplate.reduce(into: [:]) { $0[$1.uid] = $1 },
/// )
/// let legendaryGroups = try decoder.decode(LegendaryGroups.self, from: legendaryGroupsData,
///                                          configuration: configuration)
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct LegendaryGroups: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/bestiary/legendarygroups.json"

    /// Collection of legendary groups.
    @Init(label: "_")
    public var legendaryGroup: [LegendaryGroup]

    /// Metadata.
    public var meta: Meta?
}

extension LegendaryGroups: ExpressibleByArrayLiteral {
    /// Initialize ``legendaryGroup`` from an array literal.
    public init(arrayLiteral elements: LegendaryGroup...) {
        self.init(elements)
    }
}

extension LegendaryGroups: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.legendaryGroup)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
