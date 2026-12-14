//
//  SpellSources.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import MemberwiseInit

/// Classes able to learn each spell.
///
/// Maps the ``UID`` of each spell to the classes, and class variants, whose spell lists include it.
///
/// ## Parsing
/// The classes that can learn each spell are not part of ``Spell``, and are instead parsed from ``jsonPath``.
///
/// ```swift
/// let sourcesURL = sourceURL.appending(path: SpellSources.jsonPath)
/// let sourcesData = try Data(contentsOf: sourcesURL)
/// let sources = try JSONDecoder().decode(SpellSources.self, from: sourcesData)
///
/// let classes = sources.spells[spell.uid]?.classes
/// ```
@MemberwiseInit(.public)
public struct SpellSources: Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "\(Spells.jsonBasePath)/sources.json"

    /// Classes for each spell.
    @Init(label: "_")
    public var spells: [UID: Classes] = [:]
}

extension SpellSources: ExpressibleByDictionaryLiteral {
    /// Initialize ``spells`` from a dictionary literal.
    public init(dictionaryLiteral elements: (UID, Classes)...) {
        self.init(Dictionary(uniqueKeysWithValues: elements))
    }
}

public extension SpellSources {
    /// Classes able to learn a spell.
    @MemberwiseInit(.public)
    struct Classes: Equatable, Hashable, Sendable {
        /// Classes whose spell list includes the spell.
        public var classes: Set<SpellClass> = []

        /// Classes whose spell list includes the spell through an optional class variant rule.
        public var classVariants: Set<SpellClass> = []
    }
}

public extension SpellSources {
    /// Class whose spell list includes a spell.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct SpellClass: Equatable, Hashable, Sendable {
        /// Name of the class.
        public var name: String

        /// Source identifier of the class.
        public var source: String

        /// Source in which the spell was added to the class's spell list, when different from ``source``.
        public var addedIn: String?
    }
}

public extension SpellSources.SpellClass {
    /// Returns the identifier of the class.
    var uid: UID {
        UID(name, source: source)
    }
}

extension SpellSources.SpellClass: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        if lhs.name != rhs.name {
            lhs.name < rhs.name
        } else if lhs.source != rhs.source {
            lhs.source < rhs.source
        } else if lhs.addedIn != rhs.addedIn {
            lhs.addedIn.map { source in rhs.addedIn.map { source < $0 } ?? false } ?? true
        } else {
            false
        }
    }
}
