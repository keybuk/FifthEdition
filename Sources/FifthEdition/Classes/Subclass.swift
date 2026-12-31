//
//  Subclass.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import MemberwiseInit

/// Subclass that a character of a class may choose, such as the Berserker of a barbarian.
///
/// A book may give a subclass of one name to several classes, or to both editions of a class, so a subclass is
/// identified by its ``identifier`` rather than its ``uid``.
///
/// ## Parsing
/// The collection of subclasses in the 5etools data is obtained by parsing ``Classes`` and iterating the
/// ``Classes/subclasses`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Subclass: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the subclass, such as `Path of the Berserker`.
    public var name: String

    /// Name of the subclass without what every subclass of the class has in its name, such as `Berserker`.
    public var shortName: String

    /// Other names the subclass is known by.
    ///
    /// Used for searching.
    public var alias: Set<String> = []

    // MARK: Source

    /// Source identifier.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this subclass is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this subclass is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this subclass is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this subclass is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Other sources that the subclass comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that reference the subclass.
    public var referenceSources: Set<String> = []

    /// Whether the subclass has been reprinted, which it may be without saying where in ``reprintedAs``.
    public var hasReprint: Bool = false

    /// Where the subclass is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Subclass that this is a copy of.
    ///
    /// Set when the subclass is decoded as a ``Copy`` of its parent. It is encoded along with every property that
    /// was taken from the parent.
    public var copyOf: Identifier?

    /// Versions of the subclass.
    ///
    /// Each is a complete subclass that ``Classes`` decodes right after this one, with ``versionOf`` set to its
    /// ``identifier``. A subclass decoded on its own holds the identifiers of the versions it writes, without them.
    public var versions: [Identifier] = []

    /// Subclass that this is a version of.
    ///
    /// Set on each of the ``versions`` that ``Classes`` decodes. A version is complete, as a subclass of its own.
    public var versionOf: Identifier?

    // MARK: Stats

    /// Class that the subclass belongs to.
    public var characterClass: UID

    /// How the subclass casts spells, or `nil` when it doesn't give its characters spells of their own.
    public var spellcasting: CharacterClass.Spellcasting?

    // MARK: Entry

    /// Features that the subclass gives, in the order they are printed.
    public var features: [SubclassFeature.Identifier] = []

    /// Columns that the subclass adds to its class's table.
    public var tableGroups: [ClassTableGroup] = []

    // MARK: Tags

    /// Spells that the subclass gives, with a set for each choice that the player has.
    public var additionalSpells: [AdditionalSpells] = []

    /// Feats that the subclass lets the player choose.
    public var feats: [FeatureProgression<FeatCategory>] = []

    /// Optional features that the subclass lets the player choose.
    public var optionalFeatures: [FeatureProgression<OptionalFeatureType>] = []

    /// Spells that homebrew adds to the character's spell list with the subclass.
    ///
    /// The spells of the subclasses in books are in ``additionalSpells`` instead.
    public var spellList: Set<SpellListItem> = []

    /// Spells that homebrew adds with each further choice within the subclass, keyed by the name of the choice.
    public var subSubclassSpellLists: [String: Set<SpellListItem>] = [:]

    // MARK: Media

    /// Whether there is lore about the subclass.
    public var hasFluff: Bool = false

    /// Whether there are images of the subclass.
    public var hasFluffImages: Bool = false
}

extension Subclass: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .subclass
}

extension Subclass: EditionStoring {}

extension Subclass: FluffProviding {
    /// Kind of content that the fluff of a subclass is.
    public static let fluffEntity: Entity = .subclassFluff

    /// Identifiers to find the fluff of the subclass by, in order of preference.
    ///
    /// A version of a subclass that has no fluff of its own uses that of the subclass.
    public var fluffIdentifiers: [FluffIdentifier] {
        [identifier, versionOf].compactMap(\.self).map {
            FluffIdentifier($0.shortName, parent: $0.characterClass, source: $0.source)
        }
    }
}

public extension Subclass {
    /// Edition of the rules that the subclass is for.
    ///
    /// Unless it is set, the edition is inferred. A subclass that has been reprinted belongs to the ``Edition/legacy``
    /// edition, and any other to the ``Edition/modern`` one.
    var edition: Edition {
        get { _edition ?? (reprintedAs.isEmpty && !hasReprint ? .modern : .legacy) }
        set { _edition = newValue }
    }
}
