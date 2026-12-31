//
//  Skills.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import MemberwiseInit

/// Rules for skills.
///
/// Rules for skills are parsed as ``Skill/Rules`` and available through the ``skills`` property.
///
/// ## Parsing
/// The collection of rules for skills in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Skills.location {
///     let skillsData = try Data(contentsOf: sourceURL.appending(path: path))
///     let skills = try decoder.decode(Skills.self, from: skillsData, configuration: editions)
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Skills: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/skills.json"

    /// Collection of rules for skills.
    @Init(label: "_")
    public var skills: [Skill.Rules]

    /// Metadata.
    public var meta: Meta?
}

extension Skills: ExpressibleByArrayLiteral {
    /// Initialize ``skills`` from an array literal.
    public init(arrayLiteral elements: Skill.Rules...) {
        self.init(elements)
    }
}

extension Skills: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.skills)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
