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
