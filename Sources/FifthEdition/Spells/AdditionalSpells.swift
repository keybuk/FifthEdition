//
//  AdditionalSpells.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Spells given by a species, feat, optional feature, or class.
///
/// For example, a feat that gives a cantrip, and a spell to cast once each day with an ability the player chooses:
/// ```swift
/// let additionalSpells = AdditionalSpells(
///     ability: .choice([.intelligence, .wisdom, .charisma]),
///     grants: [
///         .init([.spell("Mage Hand|XPHB", level: 0)], access: .known),
///         .init([.matching(filter: "level=1|class=Wizard", count: 1)], access: .innate, frequency: .daily(1)),
///     ],
/// )
/// ```
///
/// Where the player chooses between different sets of spells there is a value for each of them, usually with a name.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct AdditionalSpells: Equatable, Hashable, Sendable {
    /// Name of the set of spells, to choose it by.
    public var name: String?

    /// Ability that the spells are cast with, or `nil` for the character's usual one.
    public var ability: SpellcastingAbility?

    /// Name of the resource that is spent to cast spells whose frequency is ``Frequency/resource(_:)``.
    public var resourceName: String?

    /// Spells that are given.
    public var grants: Set<Grant> = []
}

public extension AdditionalSpells {
    /// How the character has the spells.
    enum Access: String, CaseIterable, Codable, Sendable {
        /// Added to the list that the character chooses their spells from.
        case expanded

        /// Cast without spending the character's own spell slots.
        case innate

        /// Always known.
        case known

        /// Always prepared.
        case prepared
    }
}

public extension AdditionalSpells {
    /// How often the character can cast the spells.
    enum Frequency: Equatable, Hashable, Sendable {
        /// Can be cast at will.
        case atWill

        /// Can be cast a number of times per long rest.
        case daily(Uses)

        /// Can be cast a number of times, and never again.
        case limited(Uses)

        /// Can be cast by spending an amount of the resource that ``AdditionalSpells/resourceName`` names.
        case resource(Uses)

        /// Can be cast a number of times per short or long rest.
        case rest(Uses)

        /// Can be cast only as rituals.
        case ritual

        /// Can be cast as other spells that the character has in the same way are.
        case usual
    }
}

public extension AdditionalSpells {
    /// Spells that are given together.
    @MemberwiseInit(.public)
    struct Grant: Equatable, Hashable, Sendable {
        /// Spells that are given.
        @Init(label: "_")
        public var spells: Set<Spell>

        /// How the character has the spells.
        public var access: Access

        /// When the character gets the spells.
        public var level: Level = .any

        /// How often the character can cast the spells.
        public var frequency: Frequency = .usual
    }
}

public extension AdditionalSpells {
    /// When the character gets the spells.
    enum Level: Equatable, Hashable, Sendable {
        /// With whatever gives them, regardless of level.
        case any

        /// At a level of the character, or of the class that gives them.
        case level(Int)

        /// When the character can first cast spells of a level.
        case spellLevel(Int)
    }
}

public extension AdditionalSpells {
    /// Spell, or choice of spells, that is given.
    enum Spell: Equatable, Hashable, Sendable {
        /// Number of spells of the player's choice from a set of them.
        case choice(Set<Choice>, count: Int = 1)

        /// Every spell that matches a filter, or when there is a `count`, that number of them of the player's choice.
        case matching(filter: String, count: Int? = nil)

        /// Spell, and the level that it is cast at when that isn't its own, which is `0` for a cantrip.
        case spell(UID, level: Int? = nil)
    }
}

public extension AdditionalSpells.Spell {
    /// Spell that the player may choose.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Choice: Equatable, Hashable, Sendable {
        /// Identifier of the spell.
        @Init(label: "_")
        public var uid: UID

        /// Level that the spell is cast at when that isn't its own, which is `0` for a cantrip.
        public var level: Int?
    }
}

public extension AdditionalSpells {
    /// Ability that spells are cast with.
    enum SpellcastingAbility: Equatable, Hashable, Sendable {
        /// Ability of the player's choice from a set, which has one element when there is no choice.
        case choice(Set<Ability>)

        /// Ability that the player chose for something else that the content gives.
        case inherited
    }
}

public extension AdditionalSpells {
    /// Number of times that spells can be cast, or amount of a resource that casting one spends.
    @MemberwiseInit(.public)
    struct Uses: Equatable, Hashable, Sendable {
        /// Number of uses.
        @Init(label: "_")
        public var count: Count

        /// Whether the number applies to each spell, rather than being shared between them.
        public var isEach: Bool = false
    }
}

extension AdditionalSpells.Uses: ExpressibleByIntegerLiteral {
    /// Initialize from an integer literal as a number that is shared between the spells.
    public init(integerLiteral value: Int) {
        self.init(.number(value))
    }
}

public extension AdditionalSpells.Uses {
    /// Number of uses, which may depend on the character.
    enum Count: Equatable, Hashable, Sendable {
        /// Half of the character's proficiency bonus.
        case halfProficiencyBonus

        /// Modifier of an ability.
        case modifier(Ability)

        /// Number that is the same for every character.
        case number(Int)

        /// Character's proficiency bonus.
        case proficiencyBonus

        /// Modifier of the ability that the spells are cast with.
        case spellcastingModifier
    }
}
