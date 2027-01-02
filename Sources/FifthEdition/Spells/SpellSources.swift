//
//  SpellSources.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import MemberwiseInit

/// Classes able to learn each spell.
///
/// Maps the ``UID`` of each spell to the classes, and class variants, whose spell lists include it. Homebrew also gives
/// the subclasses, species, and others that have it.
///
/// ## Parsing
/// The classes that can learn each spell are not part of ``Spell``, and are instead parsed from the file at
/// ``location``.
///
/// ```swift
/// let sourcesURL = sourceURL.appending(path: SpellSources.location.path)
/// let sourcesData = try Data(contentsOf: sourcesURL)
/// let sources = try JSONDecoder().decode(SpellSources.self, from: sourcesData)
///
/// let classes = sources.spells[spell.uid]?.classes
/// ```
///
/// Homebrew spells aren't in that file. ``Homebrew/spellSources`` has the same for them.
@MemberwiseInit(.public)
public struct SpellSources: Equatable, Hashable, Sendable {
    /// Where the data file is found.
    public static let location: ContentLocation = .shared(path: "data/spells/sources.json")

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
    /// Classes able to learn a spell, and others that have it.
    @MemberwiseInit(.public)
    struct Classes: Equatable, Hashable, Sendable {
        /// Classes whose spell list includes the spell.
        public var classes: Set<SpellClass> = []

        /// Classes whose spell list includes the spell through an optional class variant rule.
        public var classVariants: Set<SpellClass> = []

        /// Subclasses that have the spell.
        ///
        /// For homebrew use only.
        public var subclasses: Set<SpellSubclass> = []

        /// Species that have the spell.
        ///
        /// For homebrew use only.
        public var species: Set<SpellSpecies> = []

        /// Backgrounds that have the spell.
        ///
        /// For homebrew use only.
        public var backgrounds: Set<UID> = []

        /// Feats that have the spell.
        ///
        /// For homebrew use only.
        public var feats: Set<UID> = []

        /// Optional features that have the spell.
        ///
        /// For homebrew use only.
        public var optionalFeatures: Set<SpellOptionalFeature> = []

        /// Groups that the spell is in, such as the spells of an organization.
        ///
        /// For homebrew use only.
        public var groups: Set<UID> = []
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
