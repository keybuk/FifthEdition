//
//  SubclassFeature.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import MemberwiseInit

/// Feature that a subclass gives its characters at some level, such as the Frenzy of a berserker.
///
/// Subclasses may give features of one name, even in one book, so a feature is identified by its ``identifier`` rather
/// than its ``uid``.
///
/// ## Parsing
/// The collection of the features of subclasses in the 5etools data is obtained by parsing ``Classes`` and iterating
/// the ``Classes/subclassFeatures`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct SubclassFeature: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the feature.
    public var name: String

    // MARK: Source

    /// Source identifier.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this feature is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this feature is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this feature is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this feature is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Other sources that the feature comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that reference the feature.
    public var referenceSources: Set<String> = []

    /// Where the feature is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Feature that this is a copy of.
    ///
    /// Set when the feature is decoded as a ``Copy`` of its parent. It is encoded along with every property that
    /// was taken from the parent.
    public var copyOf: Identifier?

    // MARK: Stats

    /// Subclass that gives the feature.
    public var subclass: Subclass.Identifier

    /// Level at which a character of the subclass gains the feature.
    public var level: Int

    /// What it costs to use the feature, or `nil` when it costs nothing.
    public var cost: ResourceCost?

    /// Whether the feature is an option that a book adds for an existing subclass.
    public var isClassFeatureVariant: Bool = false

    /// Whether a character gains the feature only on reaching the next level at which their class gives features of its
    /// subclass, when they choose the subclass after ``level``.
    public var isGainedAtNextFeatureLevel: Bool = false

    // MARK: Entry

    /// Description of the feature.
    public var entries: [Entry] = []

    /// Form that the feature is printed in, or `nil` for a heading followed by its ``entries``.
    public var form: ClassFeature.Form?

    /// Depth of the feature's heading, or `nil` when it isn't given.
    ///
    /// A feature with depth `2` is part of the one before it at the same level.
    public var headingDepth: Int?

    // MARK: Tags

    /// Proficiencies with armor that the feature gives, with a set for each choice that the player has.
    public var armorProficiencies: [Proficiencies<ArmorProficiency>] = []

    /// Conditions that the feature gives immunity to.
    public var conditionImmunities: Set<Susceptible> = []

    /// Types of damage that the feature gives immunity to.
    public var damageImmunities: Set<Susceptible> = []

    /// Types of damage that the feature gives resistance to.
    public var damageResistances: Set<Susceptible> = []

    /// Types of damage that the feature gives vulnerability to.
    public var damageVulnerabilities: Set<Susceptible> = []

    /// Expertise that the feature gives, with a set for each choice that the player has.
    public var expertise: [Proficiencies<SkillToolOrLanguage>] = []

    /// Languages that the feature gives, with a set for each choice that the player has.
    public var languageProficiencies: [Proficiencies<Language>] = []

    /// Points or dice that the feature gives the character to spend.
    public var resources: [ResourcePool] = []

    /// Proficiencies in saving throws that the feature gives, with a set for each choice that the player has.
    public var savingThrowProficiencies: [Proficiencies<Ability>] = []

    /// Proficiencies in skills that the feature gives, with a set for each choice that the player has.
    public var skillProficiencies: [Proficiencies<Skill>] = []

    /// Proficiencies with tools that the feature gives, with a set for each choice that the player has.
    public var toolProficiencies: [Proficiencies<Tool>] = []

    /// Kinds of weapon whose mastery properties the feature lets a character use, or `nil` when it gives none.
    public var weaponMasteries: WeaponMasteries?

    /// Proficiencies with weapons that the feature gives, with a set for each choice that the player has.
    public var weaponProficiencies: [WeaponProficiencies] = []
}

extension SubclassFeature: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .subclassFeature
}

extension SubclassFeature: EditionStoring {}
