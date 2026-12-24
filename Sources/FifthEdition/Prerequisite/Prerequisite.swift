//
//  Prerequisite.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Requirement that a character must meet before they can choose a feat, optional feature, or other content.
///
/// A character meets the prerequisite when they meet every part of it that is given. Where a part is a list, any one of
/// its elements is enough. Content with more than one way to qualify has more than one prerequisite, and the character
/// needs to meet only one of them.
///
/// For example, a feat for a character of 4th level or higher, with a Strength or Dexterity of 13 or higher:
/// ```swift
/// let prerequisite = Prerequisite(level: 4, abilities: [[.strength: 13], [.dexterity: 13]])
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Prerequisite: Equatable, Hashable, Sendable {
    // The properties are in the order that the books print them, except for the note, which follows them all.

    /// Level the character must have reached, and the class it must be in.
    public var level: Level?

    /// Warlock pact the character must have made.
    public var pact: Pact?

    /// Warlock patron the character must serve.
    public var patron: Patron?

    /// Spells, one of which the character must know.
    public var spells: [Spell] = []

    /// Species, one of which the character must be.
    public var species: [Species] = []

    /// Alignments, one of which the character must have.
    public var alignments: Creature.Alignments?

    /// Lowest ability scores, with the character needing every score in any one of the elements.
    public var abilities: [[Ability: Int]] = []

    /// Proficiencies, one of which the character must have.
    public var proficiencies: [Proficiency] = []

    /// Expertise the character must have.
    public var expertise: Expertise?

    /// Ability to cast spells that the character must have.
    public var spellcasting: Spellcasting?

    /// Spellcasting focuses, one of which the character must be able to use.
    public var spellcastingFocuses: Set<SpellcastingFocus> = []

    /// Whether the character must have psionic powers.
    public var isPsionic: Bool = false

    /// Names of features, one of which the character must have.
    ///
    /// May contain inline markup, see <doc:Markup>.
    public var features: [String] = []

    /// Feats, one of which the character must have.
    public var feats: [Content] = []

    /// Categories of feat, from one of which the character must have a feat.
    public var featCategories: [FeatCount] = []

    /// Optional features, one of which the character must have.
    public var optionalFeatures: [Content] = []

    /// Backgrounds, one of which the character must have.
    public var backgrounds: [Background] = []

    /// Items, one of which the character must have.
    ///
    /// May contain inline markup, see <doc:Markup>.
    public var items: [String] = []

    /// Abbreviations of the types that an item must have, all of which are needed.
    public var itemTypes: [String] = []

    /// Abbreviations of the properties that an item must have, all of which are needed; or empty when it must have
    /// none, and `nil` when its properties don't matter.
    public var itemProperties: [String]?

    /// Campaigns, one of which must be being played.
    public var campaigns: Set<Campaign> = []

    /// Cultures, one of which the character must be from.
    public var cultures: Set<String> = []

    /// Groups of classes, one of which the character's class must be in.
    public var classGroups: Set<ClassGroup> = []

    /// Organizations, one of which the character must be a member of.
    public var memberships: Set<Membership> = []

    /// Anything else, as human-readable text.
    public var other: Other?

    /// Categories of feat that the character must not already have a feat from.
    public var exclusiveFeatCategories: Set<FeatCategory> = []

    /// Human-readable note that accompanies the prerequisite, but isn't something the character has to meet.
    ///
    /// May contain inline markup, see <doc:Markup>.
    public var note: String?
}

public extension Prerequisite {
    /// Background that is required.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Background: Equatable, Hashable, Sendable {
        /// Name of the background.
        @Init(label: "_")
        public var name: String

        /// Text to print in place of the name.
        ///
        /// May contain inline markup, see <doc:Markup>.
        public var text: String?
    }
}

extension Prerequisite.Background: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case text = "displayEntry"
    }
}

public extension Prerequisite {
    /// Feat or optional feature that is required.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Content: Equatable, Hashable, Sendable {
        /// Identifier of the content.
        @Init(label: "_")
        public var uid: UID

        /// Name to print in place of the name in the identifier.
        public var displayName: String?
    }
}

public extension Prerequisite {
    /// Kind of expertise that is required.
    enum Expertise: String, CaseIterable, Codable, CodingKeyRepresentable, Sendable {
        /// Expertise in any skill.
        case skill
    }
}

public extension Prerequisite {
    /// Number of feats of a category that are required.
    @MemberwiseInit(.public)
    struct FeatCount: Equatable, Hashable, Sendable {
        /// Category of feat.
        @Init(label: "_")
        public var category: FeatCategory

        /// Number of feats of that category.
        public var count: Int = 1
    }
}

public extension Prerequisite {
    /// Requirement described by human-readable text.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Other: Equatable, Hashable, Sendable {
        /// Text of the requirement.
        ///
        /// May contain inline markup, see <doc:Markup>.
        @Init(label: "_")
        public var text: String

        /// Shorter text, for use in lists.
        public var summary: String?
    }
}

extension Prerequisite.Other: Codable {
    enum CodingKeys: String, CodingKey {
        case text = "entry"
        case summary = "entrySummary"
    }
}

extension Prerequisite.Other: ExpressibleByStringLiteral {
    /// Initialize from a string literal holding the text of the requirement.
    public init(stringLiteral value: String) {
        self.init(value)
    }
}

public extension Prerequisite {
    /// Species that is required.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Species: Equatable, Hashable, Sendable {
        /// Name of the species.
        @Init(label: "_")
        public var name: String

        /// Name of the subspecies, or `nil` for any of them.
        public var subspecies: String?

        /// Text to print in place of the name.
        ///
        /// May contain inline markup, see <doc:Markup>.
        public var text: String?
    }
}

extension Prerequisite.Species: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case text = "displayEntry"
        case subspecies = "subrace"
    }
}

public extension Prerequisite {
    /// Ability to cast spells that is required.
    enum Spellcasting: String, CaseIterable, Sendable {
        /// Can cast at least one spell, however they came by it.
        case any

        /// Has the Spellcasting feature.
        case feature

        /// Has the Spellcasting or Pact Magic feature.
        case featureOrPactMagic

        /// Has the Spellcasting feature from a class that prepares spells.
        case preparation
    }
}

public extension Prerequisite {
    /// Spellcasting focus that the character must be able to use.
    enum SpellcastingFocus: String, CaseIterable, Codable, Sendable {
        /// Any spellcasting focus.
        case any

        /// Arcane focus, such as a wand or crystal.
        case arcane

        /// Artisan's tools.
        case artisansTools = "artisansTool"

        /// Druidic focus, such as a sprig of mistletoe.
        case druidic = "druid"

        /// Holy symbol.
        case holySymbol = "holy"

        /// Tool.
        case tool
    }
}

extension Prerequisite.SpellcastingFocus: Comparable {
    /// Focuses have no order of their own, so are ordered by name.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
