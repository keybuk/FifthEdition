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
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct LegendaryGroups: Codable, Equatable, Hashable, Sendable {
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
