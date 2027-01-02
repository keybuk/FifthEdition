//
//  Background.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Background of a character.
///
/// What the character did before they became an adventurer.
///
/// ## Parsing
/// The collection of backgrounds in the 5etools data is obtained by parsing ``Backgrounds`` and iterating the
/// ``Backgrounds/backgrounds`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Background: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the background.
    public var name: String

    // MARK: Source

    /// Source identifier.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this background is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this background is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this background is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this background is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Other sources that the background comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that add to the background.
    public var additionalSources: Set<Citation> = []

    /// Sources that reference the background.
    public var referenceSources: Set<String> = []

    /// Where the background is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Background that this is a copy of.
    ///
    /// Set when the background is decoded as a ``Copy`` of its parent. It is encoded along with every property that was
    /// taken from the parent.
    public var copyOf: UID?

    // MARK: Stats

    /// Requirements that a character must meet to have the background.
    ///
    /// The character needs to meet only one of them.
    public var prerequisites: [Prerequisite] = []

    // MARK: Entry

    /// Description of the background.
    public var entries: [Entry] = []

    // MARK: Tags

    /// Increases to ability scores that the background gives, of which the player chooses one.
    public var abilityScoreIncreases: [AbilityScoreIncrease] = []

    /// Spells that the background gives, with a set for each choice that the player has.
    public var additionalSpells: [AdditionalSpells] = []

    /// Proficiencies in armor that the background gives, with a set for each choice that the player has.
    public var armorProficiencies: [Proficiencies<ArmorProficiency>] = []

    /// Feats that the background gives, with a set for each choice that the player has.
    public var feats: [AdditionalFeats] = []

    /// Which of the background's properties come from its feature, rather than the background itself.
    public var fromFeature: Set<FeatureProperty> = []

    /// Languages that the background gives, with a set for each choice that the player has.
    public var languageProficiencies: [Proficiencies<Language>] = []

    /// Proficiencies in skills that the background gives, with a set for each choice that the player has.
    public var skillProficiencies: [Proficiencies<Skill>] = []

    /// Proficiencies that the background gives among skills, tools, and languages together.
    public var skillToolLanguageProficiencies: [Proficiencies<SkillToolOrLanguage>] = []

    /// Equipment that a character with the background starts with.
    public var startingEquipment: [StartingEquipment] = []

    /// Proficiencies with tools that the background gives, with a set for each choice that the player has.
    public var toolProficiencies: [Proficiencies<Tool>] = []

    /// Kinds of weapon whose mastery properties the background lets a character use, or `nil` when it gives none.
    public var weaponMasteries: WeaponMasteries?

    /// Proficiencies with weapons that the background gives, with a set for each choice that the player has.
    public var weaponProficiencies: [WeaponProficiencies] = []

    // MARK: Media

    /// Whether there is lore about the background.
    public var hasFluff: Bool = false

    /// Whether there are images of the background.
    public var hasFluffImages: Bool = false
}

extension Background: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .background

    /// Edition of the rules that the background is for.
    ///
    /// Unless it is set, the background belongs to the ``Edition/legacy`` rules.
    public var edition: Edition {
        get { _edition ?? .legacy }
        set { _edition = newValue }
    }
}

extension Background: EditionStoring {}

extension Background: FluffProviding {
    /// Kind of content that the fluff of a background is.
    public static let fluffEntity: Entity = .backgroundFluff
}

public extension Background {
    /// Property of a background that may come from its feature.
    enum FeatureProperty: String, CaseIterable, Codable, Sendable {
        /// ``Background/additionalSpells`` come from the feature.
        case additionalSpells

        /// ``Background/feats`` come from the feature.
        case feats
    }
}
