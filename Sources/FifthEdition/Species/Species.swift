//
//  Species.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Species of a character.
///
/// Also known as a race in the 2014 books. A species with ``Subspecies`` is only part of what a character gains; use
/// ``merging(_:)`` for the whole.
///
/// ## Parsing
/// The collection of species in the 5etools data is obtained by parsing ``Taxonomy`` and iterating the
/// ``Taxonomy/species`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Species: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the species.
    public var name: String

    /// Other names the species is known by.
    ///
    /// Used for searching.
    public var alias: Set<String> = []

    // MARK: Source

    /// Source identifier.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this species is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this species is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this species is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this species is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Whether this species is from a legacy source.
    public var isLegacy: Bool = false

    /// Other sources that the species comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that add to the species.
    public var additionalSources: Set<Citation> = []

    /// Sources that reference the species.
    public var referenceSources: Set<String> = []

    /// Where the species is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Species that this is a copy of.
    ///
    /// Set when the species is decoded as a ``Copy`` of its parent. It is encoded along with every property that was
    /// taken from the parent.
    public var copyOf: UID?

    /// Versions of the species: one for each lineage, legacy, or ancestry that the player chooses from.
    ///
    /// Each is a complete species that ``Taxonomy`` decodes right after this one, with ``versionOf`` set to its
    /// ``uid``. A species decoded on its own holds the identities of the versions it writes, without them.
    public var versions: [UID] = []

    /// Species that this is a version of.
    ///
    /// Set on each of the ``versions`` that ``Taxonomy`` decodes, and on those of a ``Subspecies``. A version is
    /// complete, as a species of its own.
    public var versionOf: UID?

    /// Subspecies that the species includes, or `nil` for a species by itself.
    ///
    /// Set on the species that ``merging(_:)`` returns, and on the versions of a ``Subspecies`` that ``Taxonomy``
    /// decodes.
    public var subspecies: Subspecies.Identifier?

    // MARK: Stats

    /// Creature type of the species, or `nil` for the usual ``CreatureType/humanoid``.
    public var types: CreatureTypes?

    /// Text that is printed in place of ``types``, usually because the type is a choice.
    ///
    /// For homebrew use only.
    public var typeEntry: Entry?

    /// Size of the species.
    public var sizes: Sizes?

    /// Text that is printed in place of ``sizes``, usually because it says how tall the species is.
    public var sizeEntry: Entry?

    /// Speeds of the species.
    public var speeds: Speeds?

    /// Text that is printed in place of ``speeds``, usually because they depend on something.
    ///
    /// For homebrew use only.
    public var speedEntry: Entry?

    /// Increases to ability scores that the species gives, of which the player chooses one.
    public var abilityScoreIncreases: [AbilityScoreIncrease] = []

    /// Text that is printed in place of ``abilityScoreIncreases``.
    ///
    /// For homebrew use only.
    public var abilityScoreIncreaseEntry: Entry?

    /// Range in feet of the senses that the species gives.
    public var senses: [Sense: Int] = [:]

    /// Rules that say what a character of the species gains in place of what it gives, or `nil` when it gives
    /// everything.
    public var lineage: Lineage?

    /// How long members of the species live.
    public var age: Age?

    /// How to roll the height and weight of a member of the species.
    public var heightAndWeight: HeightAndWeight?

    // MARK: Entry

    /// Traits of the species.
    public var entries: [Entry] = []

    // MARK: Tags

    /// Spells that the species gives, with a set for each choice that the player has.
    public var additionalSpells: [AdditionalSpells] = []

    /// Proficiencies in armor that the species gives, with a set for each choice that the player has.
    public var armorProficiencies: [Proficiencies<ArmorProficiency>] = []

    /// Conditions that the species gives immunity to.
    public var conditionImmunities: Set<Susceptible> = []

    /// Types of damage that the species gives immunity to.
    public var damageImmunities: Set<Susceptible> = []

    /// Types of damage that the species gives resistance to.
    public var damageResistances: Set<Susceptible> = []

    /// Types of damage that the species gives vulnerability to.
    public var damageVulnerabilities: Set<Susceptible> = []

    /// Expertise that the species gives, with a set for each choice that the player has.
    public var expertise: [Proficiencies<SkillToolOrLanguage>] = []

    /// Feats that the species gives, with a set for each choice that the player has.
    public var feats: [AdditionalFeats] = []

    /// Languages that the species gives, with a set for each choice that the player has.
    public var languageProficiencies: [Proficiencies<Language>] = []

    /// Proficiencies in skills that the species gives, with a set for each choice that the player has.
    public var skillProficiencies: [Proficiencies<Skill>] = []

    /// Proficiencies that the species gives among skills, tools, and languages together.
    public var skillToolLanguageProficiencies: [Proficiencies<SkillToolOrLanguage>] = []

    /// Equipment that a character of the species starts with.
    ///
    /// For homebrew use only.
    public var startingEquipment: [StartingEquipment] = []

    /// Proficiencies with tools that the species gives, with a set for each choice that the player has.
    public var toolProficiencies: [Proficiencies<Tool>] = []

    /// Traits that the species gives.
    public var traits: Set<CharacterTrait> = []

    /// Tags of the creature type, for features and effects that apply only to some of that type.
    public var typeTags: Set<Tag> = []

    /// Kinds of weapon whose mastery properties the species lets a character use, or `nil` when it gives none.
    public var weaponMasteries: WeaponMasteries?

    /// Proficiencies with weapons that the species gives, with a set for each choice that the player has.
    public var weaponProficiencies: [WeaponProficiencies] = []

    // MARK: Media

    /// Recording of the name of the species being pronounced, as a path or URL.
    public var soundClip: MediaHref?

    /// Whether there is lore about the species.
    public var hasFluff: Bool = false

    /// Whether there are images of the species.
    public var hasFluffImages: Bool = false
}

extension Species: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .species

    /// Edition of the rules that the species is for.
    ///
    /// Unless it is set, the species belongs to the ``Edition/legacy`` rules.
    public var edition: Edition {
        get { _edition ?? .legacy }
        set { _edition = newValue }
    }
}

extension Species: EditionStoring {}

extension Species: FluffProviding {
    /// Kind of content that the fluff of a species is.
    public static let fluffEntity: Entity = .speciesFluff

    /// Identifiers to find the fluff of the species by, in order of preference.
    ///
    /// A species with a subspecies uses the fluff of the subspecies. A version that has no fluff of its own uses that
    /// of the species or subspecies that it is a version of.
    public var fluffIdentifiers: [FluffIdentifier] {
        let own = FluffIdentifier(name, source: source)
        return if let subspecies {
            [own] + subspecies.fluffIdentifiers.filter { $0 != own }
        } else if let versionOf {
            [own, FluffIdentifier(versionOf.name, source: versionOf.source)]
        } else {
            [own]
        }
    }
}

public extension Species {
    /// How long members of a species live, in years.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Age: Equatable, Hashable, Sendable {
        /// Age at which they are adults, or `nil` when it isn't given.
        public var mature: Int?

        /// Age that few of them live past, or `nil` when it isn't given.
        public var maximum: Int?
    }
}

public extension Species {
    /// How to roll the height and weight of a member of a species.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct HeightAndWeight: Equatable, Hashable, Sendable {
        /// Height in inches that the roll adds to.
        public var baseHeight: Int

        /// Roll for the height in inches to add.
        public var heightModifier: Dice

        /// Weight in pounds that the roll adds to.
        public var baseWeight: Int

        /// Roll to multiply by the height added for the weight in pounds to add, or `nil` to add the same number of
        /// pounds as inches.
        public var weightModifier: Dice?
    }
}

public extension Species {
    /// Rules that say what a character of a species gains in place of what the species gives.
    enum Lineage: Equatable, Hashable, Sendable {
        /// A lineage that gives everything itself.
        case complete

        /// Rules for lineages published for playtesting, in 2021.
        case playtest

        /// Rules for lineages from Van Richten's Guide to Ravenloft, that later books used for every species.
        case ravenloft
    }
}
