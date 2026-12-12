//
//  Spell.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import MemberwiseInit

/// Spell.
@MemberwiseInit(.public, _optionalsDefaultNil: true)
public struct Spell: Codable, Equatable, Sendable {
    /// Spell components.
    @MemberwiseInit(.public, _optionalsDefaultNil: true)
    public struct Components: Codable, Equatable, Hashable, Sendable {
        /// Material component.
        public enum Material: Equatable, Hashable, Sendable {
            /// Whether the material component is consumed by the spell.
            public enum Consume: Equatable, Hashable, Sendable {
                case consumed(Bool)
                case optional
            }

            /// Material component is required, without a description.
            case required(Bool)

            /// Description of the material component.
            case text(String)

            /// Description of the material component with cost and consumption.
            ///
            /// - Parameters:
            ///   - cost: Cost in copper pieces.
            ///   - consume: Whether the component is consumed.
            case detail(String, cost: Int? = nil, consume: Consume? = nil)
        }

        public var isVerbal: Bool?
        public var isSomatic: Bool?
        public var material: Material?

        /// "Royalty" component, as introduced in Acquisitions Incorporated.
        public var isRoyalty: Bool?
    }

    /// Spell meta-properties.
    @MemberwiseInit(.public, _optionalsDefaultNil: true)
    public struct Properties: Codable, Equatable, Hashable, Sendable {
        public var isRitual: Bool?
        public var isTechnomagic: Bool?
    }

    /// Spell range.
    @MemberwiseInit(.public, _optionalsDefaultNil: true)
    public struct Range: Codable, Equatable, Hashable, Sendable {
        public enum RangeType: String, CaseIterable, Codable, Sendable {
            case special
            case point
            case line
            case cube
            case cone
            case emanation
            case radius
            case sphere
            case hemisphere
            case cylinder
        }

        @MemberwiseInit(.public, _optionalsDefaultNil: true)
        public struct Distance: Codable, Equatable, Hashable, Sendable {
            public enum Unit: String, CaseIterable, Codable, Sendable {
                case feet
                case yards
                case miles
                /// Range of "Self", originating from the caster.
                case caster = "self"
                case touch
                case unlimited
                case plane
                case sight
            }

            @Init(label: "_")
            public var unit: Unit

            public var amount: Int?
        }

        @Init(label: "_")
        public var type: RangeType

        public var distance: Distance?
    }

    /// Dice that scale with character level, e.g. for cantrips.
    @MemberwiseInit(.public, _optionalsDefaultNil: true)
    public struct ScalingLevelDice: Codable, Equatable, Hashable, Sendable {
        public var label: String?

        /// Dice expression keyed by the character level at which it applies.
        public var scaling: [Int: String]?
    }

    public enum Subschool: String, CaseIterable, Codable, Sendable {
        case contaminated
    }

    public var name: String
    public var alias: [String]?

    public var source: String
    public var page: Page?
    public var otherSources: Set<Source>?
    public var referenceSources: Set<String>?
    public var additionalSources: Set<Source>?
    public var inSrd: SrdReference?
    public var inSrd52: SrdReference?
    public var inBasicRules: Bool?
    public var inBasicRules2024: Bool?
    public var isLegacy: Bool?

    public var reprintedAs: Set<Reprint>?

    /// Spell level, with `0` for cantrips.
    public var level: Int
    public var school: SpellSchool
    public var subschools: Set<Subschool>?
    public var properties: Properties?

    public var time: [ActivationTime]
    public var range: Range
    public var components: Components?
    public var duration: [EffectDuration]

    public var entries: [Entry]
    public var entriesHigherLevel: [Entry]?

    public var scalingLevelDice: [ScalingLevelDice]?

    public var damageInflict: Set<DamageType>?
    public var damageResist: Set<DamageType>?
    public var damageImmune: Set<DamageType>?
    public var damageVulnerable: Set<DamageType>?
    public var conditionInflict: Set<Condition>?
    public var conditionImmune: Set<Condition>?
    public var savingThrow: Set<SavingThrow>?
    public var abilityCheck: Set<SavingThrow>?
    public var spellAttack: TagSet<SpellAttack>?
    public var areaTags: TagSet<AreaTag>?
    public var miscTags: TagSet<SpellMiscTag>?
    public var affectsCreatureType: Set<CreatureType>?

    public var hasFluff: Bool?
    public var hasFluffImages: Bool?

    // TODO: _copy
}
