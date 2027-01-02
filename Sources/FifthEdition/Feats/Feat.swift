//
//  Feat.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Feat.
///
/// A talent or area of expertise that gives a character special capabilities.
///
/// ## Parsing
/// The collection of feats in the 5etools data is obtained by parsing ``Feats`` and iterating the ``Feats/feats``
/// collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Feat: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the feat.
    public var name: String

    /// Other names the feat is known by.
    ///
    /// Used for searching.
    public var alias: Set<String> = []

    // MARK: Source

    /// Source identifier.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this feat is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this feat is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this feat is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this feat is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Other sources that the feat comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that add to the feat.
    public var additionalSources: Set<Citation> = []

    /// Sources that reference the feat.
    public var referenceSources: Set<String> = []

    /// Where the feat is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Feat that this is a copy of.
    ///
    /// Set when the feat is decoded as a ``Copy`` of its parent. It is encoded along with every property that was taken
    /// from the parent.
    public var copyOf: UID?

    /// Versions of the feat: one for each way of choosing what it gives.
    ///
    /// Each is a complete feat that ``Feats`` decodes right after this one, with ``versionOf`` set to its ``uid``. A
    /// feat decoded on its own holds the identities of the versions it writes, without them.
    public var versions: [UID] = []

    /// Feat that this is a version of.
    ///
    /// Set on each of the ``versions`` that ``Feats`` decodes. A version is complete, as a feat of its own.
    public var versionOf: UID?

    // MARK: Stats

    /// Category of the feat, or `nil` for the feats of the 2014 books, which had none.
    public var category: FeatCategory?

    /// Requirements that a character must meet to choose the feat.
    ///
    /// The character needs to meet only one of them.
    public var prerequisites: [Prerequisite] = []

    /// Whether a character can choose the feat more than once, or `nil` when they can't.
    public var repeatable: Repeatable?

    // MARK: Entry

    /// Increases to ability scores that the feat gives, of which the player chooses one.
    ///
    /// The books print these as the first benefit of the feat; ``entries`` doesn't include them.
    public var abilityScoreIncreases: [AbilityScoreIncrease] = []

    /// Description of the feat.
    public var entries: [Entry] = []

    // MARK: Tags

    /// Spells that the feat gives, with a set for each choice that the player has.
    public var additionalSpells: [AdditionalSpells] = []

    /// Proficiencies in armor that the feat gives, with a set for each choice that the player has.
    public var armorProficiencies: [Proficiencies<ArmorProficiency>] = []

    /// Distance in feet that the feat adds to the range of senses.
    public var bonusSenses: [Sense: Int] = [:]

    /// Conditions that the feat gives immunity to.
    public var conditionImmunities: Set<Susceptible> = []

    /// Types of damage that the feat gives immunity to.
    public var damageImmunities: Set<Susceptible> = []

    /// Types of damage that the feat gives resistance to.
    public var damageResistances: Set<Susceptible> = []

    /// Types of damage that the feat gives vulnerability to.
    public var damageVulnerabilities: Set<Susceptible> = []

    /// Expertise that the feat gives, with a set for each choice that the player has.
    public var expertise: [Proficiencies<SkillToolOrLanguage>] = []

    /// Feats that the feat lets the player choose.
    public var feats: [FeatureProgression<FeatCategory>] = []

    /// Languages that the feat gives, with a set for each choice that the player has.
    public var languageProficiencies: [Proficiencies<Language>] = []

    /// Optional features that the feat lets the player choose.
    public var optionalFeatures: [FeatureProgression<OptionalFeatureType>] = []

    /// Proficiencies in saving throws that the feat gives, with a set for each choice that the player has.
    public var savingThrowProficiencies: [Proficiencies<Ability>] = []

    /// Range in feet of the senses that the feat gives.
    public var senses: [Sense: Int] = [:]

    /// Proficiencies in skills that the feat gives, with a set for each choice that the player has.
    public var skillProficiencies: [Proficiencies<Skill>] = []

    /// Proficiencies that the feat gives among skills, tools, and languages together.
    public var skillToolLanguageProficiencies: [Proficiencies<SkillToolOrLanguage>] = []

    /// Proficiencies with tools that the feat gives, with a set for each choice that the player has.
    public var toolProficiencies: [Proficiencies<Tool>] = []

    /// Traits that the feat gives.
    public var traits: Set<CharacterTrait> = []

    /// Kinds of weapon whose mastery properties the feat lets a character use, or `nil` when it gives none.
    public var weaponMasteries: WeaponMasteries?

    /// Proficiencies with weapons that the feat gives, with a set for each choice that the player has.
    public var weaponProficiencies: [WeaponProficiencies] = []

    // MARK: Media

    /// Whether there is lore about the feat.
    public var hasFluff: Bool = false

    /// Whether there are images of the feat.
    public var hasFluffImages: Bool = false
}

extension Feat: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .feat
}

extension Feat: EditionStoring {}

extension Feat: FluffProviding {
    /// Kind of content that the fluff of a feat is.
    public static let fluffEntity: Entity = .featFluff

    /// Identifiers to find the fluff of the feat by, in order of preference.
    ///
    /// A version of a feat that has no fluff of its own uses that of the feat.
    public var fluffIdentifiers: [FluffIdentifier] {
        [uid, versionOf].compactMap(\.self).map { FluffIdentifier($0.name, source: $0.source) }
    }
}

public extension Feat {
    /// Whether a character can choose a feat more than once.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Repeatable: Equatable, Hashable, Sendable {
        /// Text that says how the feat can be repeated.
        ///
        /// May contain inline markup, see <doc:Markup>.
        public var note: String?

        /// Whether this is left out when the feat is printed, because its text already says it.
        public var isHidden: Bool = false
    }
}
