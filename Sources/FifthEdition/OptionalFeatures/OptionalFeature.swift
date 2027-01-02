//
//  OptionalFeature.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Optional feature of a class or subclass.
///
/// A player chooses some of these from the ones with a type that their class gives, such as the Eldritch Invocations of
/// a warlock or the Metamagic options of a sorcerer.
///
/// ## Parsing
/// The collection of optional features in the 5etools data is obtained by parsing ``OptionalFeatures`` and iterating
/// the ``OptionalFeatures/optionalFeatures`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct OptionalFeature: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the optional feature.
    public var name: String

    // MARK: Source

    /// Source identifier.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this optional feature is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this optional feature is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this optional feature is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this optional feature is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Whether this optional feature is from a legacy source.
    public var isLegacy: Bool = false

    /// Other sources that the optional feature comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that reference the optional feature.
    public var referenceSources: Set<String> = []

    /// Where the optional feature is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    // MARK: Stats

    /// Types of the feature, any of which a class or subclass may let a player choose from.
    public var types: Set<OptionalFeatureType> = []

    /// Requirements that a character must meet to choose the feature.
    ///
    /// The character needs to meet only one of them.
    public var prerequisites: [Prerequisite] = []

    /// What it costs to use the feature, or `nil` when it costs nothing.
    public var cost: ResourceCost?

    /// Whether the feature is an option that a book adds for an existing class.
    public var isClassFeatureVariant: Bool = false

    // MARK: Entry

    /// Description of the feature.
    public var entries: [Entry] = []

    // MARK: Tags

    /// Spells that the optional feature gives, with a set for each choice that the player has.
    public var additionalSpells: [AdditionalSpells] = []

    /// Proficiencies in armor that the optional feature gives, with a set for each choice that the player has.
    public var armorProficiencies: [Proficiencies<ArmorProficiency>] = []

    /// Conditions that the optional feature gives immunity to.
    public var conditionImmunities: Set<Susceptible> = []

    /// Types of damage that the optional feature gives immunity to.
    public var damageImmunities: Set<Susceptible> = []

    /// Types of damage that the optional feature gives resistance to.
    public var damageResistances: Set<Susceptible> = []

    /// Types of damage that the optional feature gives vulnerability to.
    public var damageVulnerabilities: Set<Susceptible> = []

    /// Expertise that the optional feature gives, with a set for each choice that the player has.
    public var expertise: [Proficiencies<SkillToolOrLanguage>] = []

    /// Feats that the optional feature lets the player choose.
    public var feats: [FeatureProgression<FeatCategory>] = []

    /// Languages that the optional feature gives, with a set for each choice that the player has.
    public var languageProficiencies: [Proficiencies<Language>] = []

    /// Optional features that the optional feature lets the player choose.
    public var optionalFeatures: [FeatureProgression<OptionalFeatureType>] = []

    /// Range in feet of the senses that the optional feature gives.
    public var senses: [Sense: Int] = [:]

    /// Proficiencies in skills that the optional feature gives, with a set for each choice that the player has.
    public var skillProficiencies: [Proficiencies<Skill>] = []

    /// Proficiencies that the optional feature gives among skills, tools, and languages together.
    public var skillToolLanguageProficiencies: [Proficiencies<SkillToolOrLanguage>] = []

    /// Proficiencies with tools that the optional feature gives, with a set for each choice that the player has.
    public var toolProficiencies: [Proficiencies<Tool>] = []

    /// Kinds of weapon whose mastery properties the feature lets a character use, or `nil` when it gives none.
    public var weaponMasteries: WeaponMasteries?

    /// Proficiencies with weapons that the optional feature gives, with a set for each choice that the player has.
    public var weaponProficiencies: [WeaponProficiencies] = []

    // MARK: Media

    /// Whether there is lore about the optional feature.
    public var hasFluff: Bool = false

    /// Whether there are images of the optional feature.
    public var hasFluffImages: Bool = false
}

extension OptionalFeature: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .optionalFeature
}

extension OptionalFeature: EditionStoring {}

extension OptionalFeature: FluffProviding {
    /// Kind of content that the fluff of an optional feature is.
    public static let fluffEntity: Entity = .optionalFeatureFluff
}
