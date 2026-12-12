//
//  SpellSources.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import MemberwiseInit

/// Classes able to learn each spell.
///
/// Maps the source identifier and name of each spell to the classes, and class variants, whose spell lists include it.
///
/// ```swift
/// let sourcesURL = sourceURL.appending(path: SpellSources.jsonPath)
/// let sourcesData = try Data(contentsOf: sourcesURL)
/// let sources = try JSONDecoder().decode(SpellSources.self, from: sourcesData)
///
/// let classes = sources.spells["XPHB"]?["Fireball"]?.classes
/// ```
@MemberwiseInit(.public)
public struct SpellSources: Equatable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "\(SpellCompendium.jsonBasePath)/sources.json"

    /// Reference to a class.
    @MemberwiseInit(.public, _optionalsDefaultNil: true)
    public struct ClassReference: Codable, Equatable, Hashable, Sendable {
        public var name: String
        public var source: String

        /// Source in which the spell was added to the class's spell list, when different from ``source``.
        public var definedInSource: String?
    }

    /// Classes able to learn a spell.
    @MemberwiseInit(.public, _optionalsDefaultNil: true)
    public struct Classes: Codable, Equatable, Sendable {
        /// Classes whose spell list includes the spell.
        public var classes: [ClassReference]?

        /// Classes whose spell list includes the spell through an optional class variant rule.
        public var classVariants: [ClassReference]?
    }

    /// Classes for each spell, keyed by spell source identifier and then by spell name.
    @Init(label: "_")
    public var spells: [String: [String: Classes]] = [:]
}
