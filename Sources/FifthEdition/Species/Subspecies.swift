//
//  Subspecies.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Subspecies of a character's species.
///
/// Also known as a subrace in the 2014 books. A subspecies adds to its species, and replaces some of it; use
/// ``Species/merging(_:)`` for the whole of what a character gains.
///
/// ## Parsing
/// The collection of subspecies in the 5etools data is obtained by parsing ``Taxonomy`` and iterating the
/// ``Taxonomy/subspecies`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Subspecies: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the subspecies, such as `Hill`.
    ///
    /// A subspecies that has no name of its own has that of its species.
    public var name: String

    /// Other names the subspecies is known by.
    ///
    /// Used for searching.
    public var alias: Set<String> = []

    /// Species that this is a subspecies of.
    public var species: UID

    // MARK: Source

    /// Source identifier.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this subspecies is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this subspecies is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this subspecies is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this subspecies is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Whether this subspecies is from a legacy source.
    public var isLegacy: Bool = false

    /// Other sources that the subspecies comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that add to the subspecies.
    public var additionalSources: Set<Citation> = []

    /// Sources that reference the subspecies.
    public var referenceSources: Set<String> = []

    /// Where the subspecies is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Subspecies that this is a copy of.
    ///
    /// Set when the subspecies is decoded as a ``Copy`` of its parent. It is encoded along with every property that was
    /// taken from the parent.
    public var copyOf: Identifier?

    /// Versions of the subspecies: one for each ancestry or trait that the player chooses from.
    ///
    /// These are the identities of species, not subspecies, because a version changes traits of the species too.
    /// ``Taxonomy`` decodes each into ``Taxonomy/species``, with ``Species/versionOf`` set to the ``uid``
    /// of this subspecies.
    public var versions: [UID] = []

    // MARK: Stats

    /// Creature type of the subspecies, or `nil` for that of the species.
    public var types: CreatureTypes?

    /// Text that is printed in place of ``types``, usually because the type is a choice.
    ///
    /// For homebrew use only.
    public var typeEntry: Entry?

    /// Size of the subspecies, or `nil` for that of the species.
    public var sizes: Sizes?

    /// Text that is printed in place of ``sizes``, usually because it says how tall the subspecies is.
    public var sizeEntry: Entry?

    /// Speeds of the subspecies, or `nil` for that of the species.
    public var speeds: Speeds?

    /// Text that is printed in place of ``speeds``, usually because they depend on something.
    ///
    /// For homebrew use only.
    public var speedEntry: Entry?

    /// Increases to ability scores that the subspecies gives, of which the player chooses one.
    public var abilityScoreIncreases: [AbilityScoreIncrease] = []

    /// Text that is printed in place of ``abilityScoreIncreases``.
    ///
    /// For homebrew use only.
    public var abilityScoreIncreaseEntry: Entry?

    /// Range in feet of the senses that the subspecies gives.
    public var senses: [Sense: Int] = [:]

    /// Rules that say what a character of the subspecies gains in place of what it gives, or `nil` when it gives
    /// everything.
    public var lineage: Species.Lineage?

    /// How long members of the subspecies live, or `nil` for that of the species.
    public var age: Species.Age?

    /// How to roll the height and weight of a member of the subspecies, or `nil` for that of the species.
    public var heightAndWeight: Species.HeightAndWeight?

    // MARK: Entry

    /// Traits of the subspecies.
    ///
    /// These are in addition to those of the species, apart from ``replacedTraits``.
    public var entries: [Entry] = []

    /// Names of the traits of the species that the subspecies replaces, by the name of the trait in ``entries`` that
    /// takes the place of each.
    public var replacedTraits: [String: String] = [:]

    /// Properties whose values take the place of those of the species, rather than adding to them.
    ///
    /// One of these with no value takes away what the species gives.
    public var replacedProperties: Set<ReplaceableProperty> = []

    // MARK: Tags

    /// Spells that the subspecies gives, with a set for each choice that the player has.
    public var additionalSpells: [AdditionalSpells] = []

    /// Proficiencies in armor that the subspecies gives, with a set for each choice that the player has.
    public var armorProficiencies: [Proficiencies<ArmorProficiency>] = []

    /// Conditions that the subspecies gives immunity to.
    public var conditionImmunities: Set<Susceptible> = []

    /// Types of damage that the subspecies gives immunity to.
    public var damageImmunities: Set<Susceptible> = []

    /// Types of damage that the subspecies gives resistance to.
    public var damageResistances: Set<Susceptible> = []

    /// Types of damage that the subspecies gives vulnerability to.
    public var damageVulnerabilities: Set<Susceptible> = []

    /// Expertise that the subspecies gives, with a set for each choice that the player has.
    public var expertise: [Proficiencies<SkillToolOrLanguage>] = []

    /// Feats that the subspecies gives, with a set for each choice that the player has.
    public var feats: [AdditionalFeats] = []

    /// Languages that the subspecies gives, with a set for each choice that the player has.
    public var languageProficiencies: [Proficiencies<Language>] = []

    /// Proficiencies in skills that the subspecies gives, with a set for each choice that the player has.
    public var skillProficiencies: [Proficiencies<Skill>] = []

    /// Proficiencies that the subspecies gives among skills, tools, and languages together.
    public var skillToolLanguageProficiencies: [Proficiencies<SkillToolOrLanguage>] = []

    /// Equipment that a character of the subspecies starts with.
    ///
    /// For homebrew use only.
    public var startingEquipment: [StartingEquipment] = []

    /// Proficiencies with tools that the subspecies gives, with a set for each choice that the player has.
    public var toolProficiencies: [Proficiencies<Tool>] = []

    /// Traits that the subspecies gives.
    public var traits: Set<CharacterTrait> = []

    /// Tags of the creature type, for features and effects that apply only to some of that type.
    public var typeTags: Set<Tag> = []

    /// Kinds of weapon whose mastery properties the subspecies lets a character use, or `nil` when it gives none.
    public var weaponMasteries: WeaponMasteries?

    /// Proficiencies with weapons that the subspecies gives, with a set for each choice that the player has.
    public var weaponProficiencies: [WeaponProficiencies] = []

    // MARK: Media

    /// Recording of the name of the subspecies being pronounced, as a path or URL.
    public var soundClip: MediaHref?

    /// Whether there is lore about the subspecies.
    public var hasFluff: Bool = false

    /// Whether there are images of the subspecies.
    public var hasFluffImages: Bool = false
}

extension Subspecies: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .subspecies

    /// Edition of the rules that the subspecies is for.
    ///
    /// Unless it is set, the subspecies belongs to the ``Edition/legacy`` rules.
    public var edition: Edition {
        get { _edition ?? .legacy }
        set { _edition = newValue }
    }
}

extension Subspecies: EditionStoring {}

extension Subspecies: FluffProviding {
    /// Kind of content that the fluff of a subspecies is, which is that of a species.
    public static let fluffEntity: Entity = .speciesFluff

    /// Identifiers to find the fluff of the subspecies by, in order of preference.
    ///
    /// The fluff is about the species with the subspecies, so has a name such as "Elf (High)".
    public var fluffIdentifiers: [FluffIdentifier] {
        identifier.fluffIdentifiers
    }
}

public extension Subspecies {
    /// Property of a subspecies that may take the place of that of its species.
    enum ReplaceableProperty: String, CaseIterable, Codable, Sendable {
        /// ``Subspecies/abilityScoreIncreases``.
        case abilityScoreIncreases = "ability"

        /// ``Subspecies/additionalSpells``.
        case additionalSpells

        /// ``Subspecies/conditionImmunities``.
        case conditionImmunities = "conditionImmune"

        /// ``Subspecies/damageImmunities``.
        case damageImmunities = "immune"

        /// ``Subspecies/damageResistances``.
        case damageResistances = "resist"

        /// ``Subspecies/damageVulnerabilities``.
        case damageVulnerabilities = "vulnerable"

        /// ``Subspecies/heightAndWeight``.
        case heightAndWeight

        /// ``Subspecies/languageProficiencies``.
        case languageProficiencies

        /// ``Subspecies/skillProficiencies``.
        case skillProficiencies

        /// ``Subspecies/traits``.
        case traits = "traitTags"
    }
}
