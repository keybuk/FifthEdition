//
//  Spell.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import MemberwiseInit

/// Spell.
///
/// ## Parsing
/// The collection of spells in the 5etools data is obtained by parsing each ``Spells`` file and iterating the
/// ``Spells/spells`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Spell: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the spell.
    public var name: String

    /// Other names the spell is known by.
    ///
    /// Used for searching.
    public var alias: Set<String> = []

    // MARK: Source

    /// Source identifier.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this spell is present in SRD 5.1
    public var srd: Reference?

    /// Whether this spell is present in SRD 5.2
    public var srd52: Reference?

    /// Whether this spell is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this spell is present in 5.5e/2024 Basic Rules
    public var basicRules2024: Reference?

    /// Whether this spell is from a legacy source.
    public var isLegacy: Bool = false

    /// Other sources that the spell comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that add to the spell.
    public var additionalSources: Set<Citation> = []

    /// Sources that reference the spell.
    public var referenceSources: Set<String> = []

    /// Where the spell is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Spell that this is a copy of.
    ///
    /// Set when the spell is decoded as a ``Copy`` of its parent. It is encoded along with every property that was
    /// taken from the parent.
    public var copyOf: UID?

    // MARK: Stats

    /// Spell level, with `0` for cantrips.
    public var level: Int

    /// School of magic.
    public var school: SpellSchool

    /// Further categories within ``school``.
    public var subschools: Set<SpellSchool.Subschool> = []

    /// Whether the spell can be cast as a ritual.
    public var canBeRitual: Bool = false

    /// Whether the spell is technomagic.
    public var isTechnomagic: Bool = false

    /// Casting times.
    public var castingTime: Set<ActivationTime>

    /// Range of the spell.
    public var range: EffectRange

    /// Components required to cast the spell.
    ///
    /// Components sort in the order a spell lists them.
    public var components: Set<Component> = []

    /// Durations of the spell's effect.
    public var duration: Set<EffectDuration>

    // MARK: Entry

    /// Description of the spell.
    public var entries: [Entry]

    /// Description of the spell's effect when cast using a higher level spell slot.
    public var entriesHigherLevel: [Entry] = []

    // MARK: Tags

    /// Types of damage the spell inflicts.
    public var damageInflict: Set<Damage> = []

    /// Types of damage the spell grants resistance to.
    public var damageResist: Set<Damage> = []

    /// Types of damage the spell grants immunity to.
    public var damageImmune: Set<Damage> = []

    /// Types of damage the spell makes vulnerable to.
    public var damageVulnerable: Set<Damage> = []

    /// Conditions the spell inflicts.
    public var conditionInflict: Set<Condition> = []

    /// Conditions the spell grants immunity to.
    public var conditionImmune: Set<Condition> = []

    /// Saving throws the spell forces.
    public var savingThrow: Set<Ability> = []

    /// Ability checks the spell requires.
    public var abilityCheck: Set<Ability> = []

    /// Types of spell attack the spell makes.
    public var spellAttack: Set<SpellAttack> = []

    /// Shapes of area and kinds of target the spell affects.
    public var areaTags: Set<AreaTag> = []

    /// Miscellaneous tags.
    public var miscTags: Set<SpellMiscTag> = []

    /// Types of creature the spell affects.
    public var affectsCreatureType: Set<CreatureType> = []

    /// Dice that scale with character level.
    public var leveledDice: [LeveledDice] = []

    // MARK: Media

    /// Whether there is lore about the spell.
    public var hasFluff: Bool = false

    /// Whether there are images of the spell.
    public var hasFluffImages: Bool = false
}

extension Spell: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .spell
}

extension Spell: EditionStoring {}

extension Spell: FluffProviding {
    /// Kind of content that the fluff of a spell is.
    public static let fluffEntity: Entity = .spellFluff
}

public extension Spell {
    /// Dice that scale with character level, e.g. for cantrips.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct LeveledDice: Equatable, Hashable, Sendable {
        /// Label for the dice, e.g. "Acid damage".
        public var label: String?

        /// Dice keyed by the character level at which they apply.
        public var scaling: [Int: Dice] = [:]
    }
}
