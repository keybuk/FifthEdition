//
//  CharacterClass.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import MemberwiseInit

/// Class of a character, such as a barbarian or wizard.
///
/// A class lists the ``ClassFeature``s that it gives, and a character of the class goes on to choose a
/// ``Subclass`` with features of its own.
///
/// ## Parsing
/// The collection of classes in the 5etools data is obtained by parsing ``Classes`` and iterating the
/// ``Classes/classes`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct CharacterClass: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the class.
    public var name: String

    /// Other names the class is known by.
    ///
    /// Used for searching.
    public var alias: Set<String> = []

    // MARK: Source

    /// Source identifier.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this class is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this class is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this class is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this class is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Other sources that the class comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that reference the class.
    public var referenceSources: Set<String> = []

    /// Whether the class has been reprinted, which it may be without saying where in ``reprintedAs``.
    public var hasReprint: Bool = false

    /// Where the class is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Class that this is a copy of.
    ///
    /// Set when the class is decoded as a ``Copy`` of its parent. It is encoded along with every property that
    /// was taken from the parent.
    public var copyOf: UID?

    /// Versions of the class.
    ///
    /// Each is a complete class that ``Classes`` decodes right after this one, with ``versionOf`` set to its ``uid``. A
    /// class decoded on its own holds the identities of the versions it writes, without them.
    public var versions: [UID] = []

    /// Class that this is a version of.
    ///
    /// Set on each of the ``versions`` that ``Classes`` decodes. A version is complete, as a class of its own.
    public var versionOf: UID?

    // MARK: Stats

    /// Abilities that matter most to the class.
    ///
    /// Each element is a choice of its own, with every ability in it needed. The fighter has `[[.strength],
    /// [.dexterity]]` for Strength or Dexterity, and the monk `[[.dexterity, .wisdom]]` for Dexterity and Wisdom.
    public var primaryAbility: [Set<Ability>] = []

    /// Die that a character of the class rolls for hit points, or `nil` when the class doesn't give one, as for a
    /// sidekick.
    public var hitDie: Die?

    /// Saving throws that the class gives proficiency in.
    public var savingThrows: Set<Ability> = []

    /// Proficiencies that the class gives to a new character.
    public var startingProficiencies: StartingProficiencies?

    /// Equipment that the class gives to a new character.
    public var startingEquipment: Equipment?

    /// Requirements that a character must meet to take the class at all, or `nil` when there are none.
    public var requirements: Requirements?

    /// Other requirements for the class that homebrew gives in words, or `nil` when there are none.
    ///
    /// May contain inline markup. See <doc:Markup>.
    public var otherRequirements: String?

    /// Rules for gaining the class in addition to another, or `nil` when a character can't.
    public var multiclassing: Multiclassing?

    /// How the class casts spells, or `nil` when it doesn't.
    public var spellcasting: Spellcasting?

    /// Groups of classes that this one is in.
    public var classGroups: Set<Prerequisite.ClassGroup> = []

    /// Whether the class is for the sidekick of a party, rather than one of its members.
    public var isSidekick: Bool = false

    /// Whether the class is a hero class.
    public var isHero: Bool = false

    /// Classes that this one presents under a new name.
    public var reskinOf: [UID] = []

    /// Other classes whose subclasses a character of this class may choose.
    public var subclassesFrom: Set<UID> = []

    // MARK: Entry

    /// What the class calls its subclasses, such as `Primal Path`, or `nil` when it has none.
    public var subclassTitle: String?

    /// Features that the class gives, in the order they are printed.
    public var features: [Feature] = []

    /// Columns of the class's table, besides those that every class has.
    public var tableGroups: [ClassTableGroup] = []

    // MARK: Tags

    /// Spells that the class gives, with a set for each choice that the player has.
    public var additionalSpells: [AdditionalSpells] = []

    /// Feats that the class lets the player choose.
    public var feats: [FeatureProgression<FeatCategory>] = []

    /// Optional features that the class lets the player choose.
    public var optionalFeatures: [FeatureProgression<OptionalFeatureType>] = []

    /// Spells that homebrew puts on the spell list of the class.
    ///
    /// The spells of the classes in books are found with ``SpellSources`` instead.
    public var spellList: Set<SpellListItem> = []

    /// Number of kinds of weapon whose mastery properties a character can use, from each level that changes it.
    public var weaponMasteries: [Int: Int] = [:]

    // MARK: Media

    /// Whether there is lore about the class.
    public var hasFluff: Bool = false

    /// Whether there are images of the class.
    public var hasFluffImages: Bool = false
}

extension CharacterClass: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .class
}

extension CharacterClass: EditionStoring {}

extension CharacterClass: FluffProviding {
    /// Kind of content that the fluff of a class is.
    public static let fluffEntity: Entity = .classFluff

    /// Identifiers to find the fluff of the class by, in order of preference.
    ///
    /// A version of a class that has no fluff of its own uses that of the class.
    public var fluffIdentifiers: [FluffIdentifier] {
        [uid, versionOf].compactMap(\.self).map { FluffIdentifier($0.name, source: $0.source) }
    }
}

public extension CharacterClass {
    /// Edition of the rules that the class is for.
    ///
    /// Unless it is set, the edition is inferred. A class that has been reprinted belongs to the ``Edition/legacy``
    /// edition, and any other to the ``Edition/modern`` one.
    var edition: Edition {
        get { _edition ?? (reprintedAs.isEmpty && !hasReprint ? .modern : .legacy) }
        set { _edition = newValue }
    }
}
