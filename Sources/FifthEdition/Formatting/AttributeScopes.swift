//
//  AttributeScopes.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/7/26.
//

import Foundation

public extension AttributeScopes {
    /// Attributes for text formatted from FifthEdition types and inline markup.
    struct FifthEditionAttributes: AttributeScope {
        /// Attributes for text formatted from the stats of a ``Creature``.
        public struct CreatureAttributes: AttributeScope {
            public enum AlignmentAttribute: AttributedStringKey {
                public typealias Value = Creature.Alignment
                public static let name = "Creature.Alignment"
            }

            public enum AlignmentsAttribute: AttributedStringKey {
                public typealias Value = Creature.Alignments
                public static let name = "Creature.Alignments"
            }

            public enum ChallengeAttribute: AttributedStringKey {
                public typealias Value = Creature.Challenge
                public static let name = "Creature.Challenge"
            }

            public enum ChallengeEncounterAttribute: AttributedStringKey {
                public typealias Value = Creature.Challenge.Encounter
                public static let name = "Creature.Challenge.Encounter"
            }

            public enum LanguagesAttribute: AttributedStringKey {
                public typealias Value = Creature.Languages
                public static let name = "Creature.Languages"
            }

            public enum ResourcesAttribute: AttributedStringKey {
                public typealias Value = Creature.Resources
                public static let name = "Creature.Resources"
            }

            public enum SavingThrowsAttribute: AttributedStringKey {
                public typealias Value = Creature.SavingThrows
                public static let name = "Creature.SavingThrows"
            }

            public enum SidekickAttribute: AttributedStringKey {
                public typealias Value = Creature.Sidekick
                public static let name = "Creature.Sidekick"
            }

            public enum SidekickLevelAttribute: AttributedStringKey {
                public typealias Value = Int
                public static let name = "SidekickLevel"
            }

            public enum SkillsAttribute: AttributedStringKey {
                public typealias Value = Creature.Skills
                public static let name = "Creature.Skills"
            }

            public enum ToolsAttribute: AttributedStringKey {
                public typealias Value = Creature.Tools
                public static let name = "Creature.Tools"
            }

            /// Attribute holding the ``Creature/Alignment`` that the text was formatted from.
            public let alignment: AlignmentAttribute

            /// Attribute holding the ``Creature/Alignments`` that the text was formatted from.
            public let alignments: AlignmentsAttribute

            /// Attribute holding the ``Creature/Challenge`` that the text was formatted from.
            public let challenge: ChallengeAttribute

            /// Attribute holding the ``Creature/Challenge/Encounter`` that the text was formatted from.
            public let challengeEncounter: ChallengeEncounterAttribute

            /// Attribute holding the ``Creature/Languages`` that the text was formatted from.
            public let languages: LanguagesAttribute

            /// Attribute holding the ``Creature/Resources`` that the text was formatted from.
            public let resources: ResourcesAttribute

            /// Attribute holding the ``Creature/SavingThrows`` that the text was formatted from.
            public let savingThrows: SavingThrowsAttribute

            /// Attribute holding the ``Creature/Sidekick`` that the text was formatted from.
            public let sidekick: SidekickAttribute

            /// Attribute holding the sidekick level that the text was formatted from.
            public let sidekickLevel: SidekickLevelAttribute

            /// Attribute holding the ``Creature/Skills`` that the text was formatted from.
            public let skills: SkillsAttribute

            /// Attribute holding the ``Creature/Tools`` that the text was formatted from.
            public let tools: ToolsAttribute
        }

        public enum AbilityAttribute: AttributedStringKey {
            public typealias Value = Ability
            public static let name = "Ability"
        }

        public enum AbilityFormulaAttribute: AttributedStringKey {
            public typealias Value = Entry.AbilityFormula
            public static let name = "Entry.AbilityFormula"
        }

        public enum AbilityGenericAttribute: AttributedStringKey {
            public typealias Value = Entry.AbilityGeneric
            public static let name = "Entry.AbilityGeneric"
        }

        public enum AbilityModifierAttribute: AttributedStringKey {
            public typealias Value = AbilityModifier
            public static let name = "AbilityModifier"
        }

        public enum AbilityScoreAttribute: AttributedStringKey {
            public typealias Value = AbilityScore
            public static let name = "AbilityScore"
        }

        public enum AbilityScoreIncreaseAttribute: AttributedStringKey {
            public typealias Value = AbilityScoreIncrease
            public static let name = "AbilityScoreIncrease"
        }

        public enum ActivationTimeAttribute: AttributedStringKey {
            public typealias Value = ActivationTime
            public static let name = "ActivationTime"
        }

        public enum AdventureLevelAttribute: AttributedStringKey {
            public typealias Value = Adventure.Level
            public static let name = "Adventure.Level"
        }

        public enum AlignmentAttribute: AttributedStringKey {
            public typealias Value = Alignment
            public static let name = "Alignment"
        }

        public enum ArmorClassAttribute: AttributedStringKey {
            public typealias Value = ArmorClass
            public static let name = "ArmorClass"
        }

        public enum BastionFacilityHirelingCountAttribute: AttributedStringKey {
            public typealias Value = BastionFacility.HirelingCount
            public static let name = "BastionFacility.HirelingCount"
        }

        public enum BastionFacilityOrderAttribute: AttributedStringKey {
            public typealias Value = BastionFacility.Order
            public static let name = "BastionFacility.Order"
        }

        public enum BastionFacilitySpaceAttribute: AttributedStringKey {
            public typealias Value = BastionFacility.Space
            public static let name = "BastionFacility.Space"
        }

        public enum BonusAttribute: AttributedStringKey {
            public typealias Value = Entry.Bonus
            public static let name = "Entry.Bonus"
        }

        public enum CardSuitAttribute: AttributedStringKey {
            public typealias Value = Card.Suit
            public static let name = "Card.Suit"
        }

        public enum CardValueAttribute: AttributedStringKey {
            public typealias Value = Card.Value
            public static let name = "Card.Value"
        }

        public enum ChallengeRatingAttribute: AttributedStringKey {
            public typealias Value = ChallengeRating
            public static let name = "ChallengeRating"
        }

        public enum CharacterOptionTypeAttribute: AttributedStringKey {
            public typealias Value = CharacterOption.OptionType
            public static let name = "CharacterOption.OptionType"
        }

        public enum ColorAttribute: AttributedStringKey {
            public typealias Value = String
            public static let name = "Color"
        }

        public enum ConditionAttribute: AttributedStringKey {
            public typealias Value = Condition
            public static let name = "Condition"
        }

        public enum ContentsAttribute: AttributedStringKey {
            public typealias Value = Contents
            public static let name = "Contents"
        }

        public enum CostAttribute: AttributedStringKey {
            public typealias Value = Cost
            public static let name = "Cost"
        }

        public enum CreatureTypeAttribute: AttributedStringKey {
            public typealias Value = CreatureType
            public static let name = "CreatureType"
        }

        public enum CreatureTypesAttribute: AttributedStringKey {
            public typealias Value = CreatureTypes
            public static let name = "CreatureTypes"
        }

        public enum CustomPropertyAttribute: AttributedStringKey {
            public typealias Value = CustomProperty
            public static let name = "CustomProperty"
        }

        public enum DamageAttribute: AttributedStringKey {
            public typealias Value = Damage
            public static let name = "Damage"
        }

        public enum DeityTitleAttribute: AttributedStringKey {
            public typealias Value = String
            public static let name = "DeityTitle"
        }

        public enum DiceAttribute: AttributedStringKey {
            public typealias Value = Dice
            public static let name = "Dice"
        }

        public enum DieAttribute: AttributedStringKey {
            public typealias Value = Die
            public static let name = "Die"
        }

        public enum DifficultyClassAttribute: AttributedStringKey {
            public typealias Value = MarkupDifficultyClass
            public static let name = "MarkupDifficultyClass"
        }

        public enum DomainAttribute: AttributedStringKey {
            public typealias Value = Domain
            public static let name = "Domain"
        }

        public enum EffectDistanceAttribute: AttributedStringKey {
            public typealias Value = EffectDistance
            public static let name = "EffectDistance"
        }

        public enum EffectDurationAttribute: AttributedStringKey {
            public typealias Value = EffectDuration
            public static let name = "EffectDuration"
        }

        public enum EffectRangeAttribute: AttributedStringKey {
            public typealias Value = EffectRange
            public static let name = "EffectRange"
        }

        public enum EffectShapeAttribute: AttributedStringKey {
            public typealias Value = EffectShape
            public static let name = "EffectShape"
        }

        public enum ExperiencePointsAttribute: AttributedStringKey {
            public typealias Value = ExperiencePoints
            public static let name = "ExperiencePoints"
        }

        public enum FeatCategoryAttribute: AttributedStringKey {
            public typealias Value = FeatCategory
            public static let name = "FeatCategory"
        }

        public enum FontAttribute: AttributedStringKey {
            public typealias Value = String
            public static let name = "Font"
        }

        public enum FootnoteAttribute: AttributedStringKey {
            public typealias Value = MarkupFootnote
            public static let name = "MarkupFootnote"
        }

        public enum GearAttribute: AttributedStringKey {
            public typealias Value = Gear
            public static let name = "Gear"
        }

        public enum HabitatAttribute: AttributedStringKey {
            public typealias Value = Habitat
            public static let name = "Habitat"
        }

        public enum HazardTypeAttribute: AttributedStringKey {
            public typealias Value = HazardType
            public static let name = "HazardType"
        }

        public enum HighlightColorAttribute: AttributedStringKey {
            public typealias Value = String
            public static let name = "HighlightColor"
        }

        public enum HitPointsAttribute: AttributedStringKey {
            public typealias Value = HitPoints
            public static let name = "HitPoints"
        }

        public enum HomebrewAttribute: AttributedStringKey {
            public typealias Value = MarkupHomebrew
            public static let name = "MarkupHomebrew"
        }

        public enum ItemArmorAttribute: AttributedStringKey {
            public typealias Value = Item.Armor
            public static let name = "Item.Armor"
        }

        public enum ItemAttunementAttribute: AttributedStringKey {
            public typealias Value = Item.Attunement
            public static let name = "Item.Attunement"
        }

        public enum ItemClassificationAttribute: AttributedStringKey {
            public typealias Value = Item.Classification
            public static let name = "Item.Classification"
        }

        public enum ItemDimensionsAttribute: AttributedStringKey {
            public typealias Value = Item.Dimensions
            public static let name = "Item.Dimensions"
        }

        public enum ItemMasteryAttribute: AttributedStringKey {
            public typealias Value = ItemMastery
            public static let name = "ItemMastery"
        }

        public enum ItemPropertyAttribute: AttributedStringKey {
            public typealias Value = ItemProperty
            public static let name = "ItemProperty"
        }

        public enum ItemTransportAttribute: AttributedStringKey {
            public typealias Value = Item.Transport
            public static let name = "Item.Transport"
        }

        public enum ItemWeightAttribute: AttributedStringKey {
            public typealias Value = Item.Weight
            public static let name = "Item.Weight"
        }

        public enum LabelAttribute: AttributedStringKey {
            public typealias Value = MarkupLabel
            public static let name = "MarkupLabel"
        }

        public enum LanguageAttribute: AttributedStringKey {
            public typealias Value = Language
            public static let name = "Language"
        }

        public enum LanguageTypeAttribute: AttributedStringKey {
            public typealias Value = Language.LanguageType
            public static let name = "Language.LanguageType"
        }

        public enum MovementAttribute: AttributedStringKey {
            public typealias Value = Movement
            public static let name = "Movement"
        }

        public enum OptionalFeatureTypeAttribute: AttributedStringKey {
            public typealias Value = OptionalFeatureType
            public static let name = "OptionalFeatureType"
        }

        public enum OrdinalAttribute: AttributedStringKey {
            public typealias Value = Ordinal
            public static let name = "Ordinal"
        }

        public enum PassiveAttribute: AttributedStringKey {
            public typealias Value = Passive
            public static let name = "Passive"
        }

        public enum PrerequisiteAttribute: AttributedStringKey {
            public typealias Value = Prerequisite
            public static let name = "Prerequisite"
        }

        public enum ProficiencyBonusAttribute: AttributedStringKey {
            public typealias Value = ProficiencyBonus
            public static let name = "ProficiencyBonus"
        }

        public enum PsiCostAttribute: AttributedStringKey {
            public typealias Value = ClosedRange<Int>
            public static let name = "PsiCost"
        }

        public enum PsionicConcentrationAttribute: AttributedStringKey {
            public typealias Value = Psionic.Mode.Concentration
            public static let name = "Psionic.Mode.Concentration"
        }

        public enum PsionicOrderAttribute: AttributedStringKey {
            public typealias Value = Psionic.Order
            public static let name = "Psionic.Order"
        }

        public enum PsionicTypeAttribute: AttributedStringKey {
            public typealias Value = Psionic.PsionicType
            public static let name = "Psionic.PsionicType"
        }

        public enum RarityAttribute: AttributedStringKey {
            public typealias Value = Rarity
            public static let name = "Rarity"
        }

        public enum RecipeServingsAttribute: AttributedStringKey {
            public typealias Value = Recipe.Servings
            public static let name = "Recipe.Servings"
        }

        public enum RecipeTimeAttribute: AttributedStringKey {
            public typealias Value = ClosedRange<Int>
            public static let name = "RecipeTime"
        }

        public enum RecipeTimeTypeAttribute: AttributedStringKey {
            public typealias Value = Recipe.TimeType
            public static let name = "Recipe.TimeType"
        }

        public enum ReferenceAttribute: AttributedStringKey {
            public typealias Value = MarkupReference
            public static let name = "MarkupReference"
        }

        public enum ResourceAttribute: AttributedStringKey {
            public typealias Value = Resource
            public static let name = "Resource"
        }

        public enum ResourceCostAttribute: AttributedStringKey {
            public typealias Value = ResourceCost
            public static let name = "ResourceCost"
        }

        public enum RewardTypeAttribute: AttributedStringKey {
            public typealias Value = Reward.RewardType
            public static let name = "Reward.RewardType"
        }

        public enum RollAttribute: AttributedStringKey {
            public typealias Value = MarkupRoll
            public static let name = "MarkupRoll"
        }

        public enum RuleTypeAttribute: AttributedStringKey {
            public typealias Value = Rule.RuleType
            public static let name = "Rule.RuleType"
        }

        public enum SenseAttribute: AttributedStringKey {
            public typealias Value = Sense
            public static let name = "Sense"
        }

        public enum SenseRangeAttribute: AttributedStringKey {
            public typealias Value = SenseRange
            public static let name = "SenseRange"
        }

        public enum SidekickTypeAttribute: AttributedStringKey {
            public typealias Value = SidekickType
            public static let name = "SidekickType"
        }

        public enum SizeAttribute: AttributedStringKey {
            public typealias Value = Size
            public static let name = "Size"
        }

        public enum SizesAttribute: AttributedStringKey {
            public typealias Value = Sizes
            public static let name = "Sizes"
        }

        public enum SkillAttribute: AttributedStringKey {
            public typealias Value = Skill
            public static let name = "Skill"
        }

        public enum SpeedAttribute: AttributedStringKey {
            public typealias Value = Speed
            public static let name = "Speed"
        }

        public enum SpeedsAttribute: AttributedStringKey {
            public typealias Value = Speeds
            public static let name = "Speeds"
        }

        public enum SpellComponentAttribute: AttributedStringKey {
            public typealias Value = Spell.Component
            public static let name = "SpellComponent"
        }

        public enum SpellLevelAttribute: AttributedStringKey {
            public typealias Value = Int
            public static let name = "SpellLevel"
        }

        public enum SpellSchoolAttribute: AttributedStringKey {
            public typealias Value = SpellSchool
            public static let name = "SpellSchool"
        }

        public enum SpellSubschoolAttribute: AttributedStringKey {
            public typealias Value = SpellSchool.Subschool
            public static let name = "SpellSubschool"
        }

        public enum SusceptibleAttribute: AttributedStringKey {
            public typealias Value = Susceptible
            public static let name = "Susceptible"
        }

        public enum TableRollAttribute: AttributedStringKey {
            public typealias Value = Entry.Table.Cell.Roll
            public static let name = "Entry.Table.Cell.Roll"
        }

        public enum TagAttribute: AttributedStringKey {
            public typealias Value = Tag
            public static let name = "Tag"
        }

        public enum TelepathyAttribute: AttributedStringKey {
            public typealias Value = Telepathy
            public static let name = "Telepathy"
        }

        public enum TextStyleAttribute: AttributedStringKey {
            public typealias Value = MarkupTextStyle
            public static let name = "MarkupTextStyle"
        }

        public enum ThreatRatingAttribute: AttributedStringKey {
            public typealias Value = ThreatRating
            public static let name = "ThreatRating"
        }

        public enum ToolAttribute: AttributedStringKey {
            public typealias Value = Tool
            public static let name = "Tool"
        }

        public enum TooltipAttribute: AttributedStringKey {
            public typealias Value = String
            public static let name = "Tooltip"
        }

        public enum TrapTypeAttribute: AttributedStringKey {
            public typealias Value = TrapType
            public static let name = "TrapType"
        }

        public enum TreasureAttribute: AttributedStringKey {
            public typealias Value = Treasure
            public static let name = "Treasure"
        }

        public enum UnitAttribute: AttributedStringKey {
            public typealias Value = MarkupUnit
            public static let name = "MarkupUnit"
        }

        public enum VariableAttribute: AttributedStringKey {
            public typealias Value = String
            public static let name = "Variable"
        }

        public enum VehicleCapacityAttribute: AttributedStringKey {
            public typealias Value = Vehicle.Capacity
            public static let name = "Vehicle.Capacity"
        }

        public enum VehicleCargoAttribute: AttributedStringKey {
            public typealias Value = Vehicle.Cargo
            public static let name = "Vehicle.Cargo"
        }

        public enum VehicleDimensionsAttribute: AttributedStringKey {
            public typealias Value = Vehicle.Dimensions
            public static let name = "Vehicle.Dimensions"
        }

        public enum VehicleHitPointsAttribute: AttributedStringKey {
            public typealias Value = Vehicle.HitPoints
            public static let name = "Vehicle.HitPoints"
        }

        public enum VehiclePaceAttribute: AttributedStringKey {
            public typealias Value = Vehicle.Pace
            public static let name = "Vehicle.Pace"
        }

        public enum VehicleStationCostAttribute: AttributedStringKey {
            public typealias Value = Vehicle.Station.Cost
            public static let name = "Vehicle.Station.Cost"
        }

        public enum VehicleTerrainAttribute: AttributedStringKey {
            public typealias Value = Vehicle.Terrain
            public static let name = "Vehicle.Terrain"
        }

        public enum VehicleUpgradeTypeAttribute: AttributedStringKey {
            public typealias Value = VehicleUpgradeType
            public static let name = "VehicleUpgradeType"
        }

        public enum WeaponDamageAttribute: AttributedStringKey {
            public typealias Value = Item.WeaponDamage
            public static let name = "Item.WeaponDamage"
        }

        /// Attribute holding the ``Ability`` that the text was formatted from.
        public let ability: AbilityAttribute

        /// Attribute holding the ``Entry/AbilityFormula`` that the text was formatted from.
        public let abilityFormula: AbilityFormulaAttribute

        /// Attribute holding the ``Entry/AbilityGeneric`` that the text was formatted from.
        public let abilityGeneric: AbilityGenericAttribute

        /// Attribute holding the ``AbilityModifier`` that the text was formatted from.
        public let abilityModifier: AbilityModifierAttribute

        /// Attribute holding the ``AbilityScore`` that the text was formatted from.
        public let abilityScore: AbilityScoreAttribute

        /// Attribute holding the ``AbilityScoreIncrease`` that the text was formatted from.
        public let abilityScoreIncrease: AbilityScoreIncreaseAttribute

        /// Attribute holding the ``ActivationTime`` that the text was formatted from.
        public let activationTime: ActivationTimeAttribute

        /// Attribute holding the ``Adventure/Level`` that the text was formatted from.
        public let adventureLevel: AdventureLevelAttribute

        /// Attribute holding the ``Alignment`` that the text was formatted from.
        public let alignment: AlignmentAttribute

        /// Attribute holding the ``ArmorClass`` that the text was formatted from.
        public let armorClass: ArmorClassAttribute

        /// Attribute holding the ``BastionFacility/HirelingCount`` that the text was formatted from.
        public let bastionFacilityHirelingCount: BastionFacilityHirelingCountAttribute

        /// Attribute holding the ``BastionFacility/Order`` that the text was formatted from.
        public let bastionFacilityOrder: BastionFacilityOrderAttribute

        /// Attribute holding the ``BastionFacility/Space`` that the text was formatted from.
        public let bastionFacilitySpace: BastionFacilitySpaceAttribute

        /// Attribute holding the ``Entry/Bonus`` that the text was formatted from.
        public let bonus: BonusAttribute

        /// Attribute holding the ``Card/Suit`` that the text was formatted from.
        public let cardSuit: CardSuitAttribute

        /// Attribute holding the ``Card/Value`` that the text was formatted from.
        public let cardValue: CardValueAttribute

        /// Attribute holding the ``ChallengeRating`` that the text was formatted from.
        public let challengeRating: ChallengeRatingAttribute

        /// Attribute holding the ``CharacterOption/OptionType`` that the text was formatted from.
        public let characterOptionType: CharacterOptionTypeAttribute

        /// Attribute holding the text color given by inline markup.
        public let color: ColorAttribute

        /// Attribute holding the ``Condition`` that the text was formatted from.
        public let condition: ConditionAttribute

        /// Attribute holding the ``Contents`` that the text was formatted from.
        public let contents: ContentsAttribute

        /// Attribute holding the ``Cost`` that the text was formatted from.
        public let cost: CostAttribute

        /// Attribute holding the ``CreatureType`` that the text was formatted from.
        public let creatureType: CreatureTypeAttribute

        /// Attribute holding the ``CreatureTypes`` that the text was formatted from.
        public let creatureTypes: CreatureTypesAttribute

        /// Attribute holding the ``CustomProperty`` that the text was formatted from.
        public let customProperty: CustomPropertyAttribute

        /// Attribute holding the ``Damage`` that the text was formatted from.
        public let damage: DamageAttribute

        /// Attribute holding the title of a deity that the text was formatted from.
        public let deityTitle: DeityTitleAttribute

        /// Attribute holding the ``Dice`` formula that the text was formatted from.
        public let dice: DiceAttribute

        /// Attribute holding the ``Die`` that the text was formatted from.
        public let die: DieAttribute

        /// Attribute holding the ``MarkupDifficultyClass`` given by inline markup.
        public let difficultyClass: DifficultyClassAttribute

        /// Attribute holding the ``Domain`` that the text was formatted from.
        public let domain: DomainAttribute

        /// Attribute holding the ``EffectDistance`` that the text was formatted from.
        public let effectDistance: EffectDistanceAttribute

        /// Attribute holding the ``EffectDuration`` that the text was formatted from.
        public let effectDuration: EffectDurationAttribute

        /// Attribute holding the ``EffectRange`` that the text was formatted from.
        public let effectRange: EffectRangeAttribute

        /// Attribute holding the ``EffectShape`` that the text was formatted from.
        public let effectShape: EffectShapeAttribute

        /// Attribute holding the ``ExperiencePoints`` that the text was formatted from.
        public let experiencePoints: ExperiencePointsAttribute

        /// Attribute holding the ``FeatCategory`` that the text was formatted from.
        public let featCategory: FeatCategoryAttribute

        /// Attribute holding the name of the font given by inline markup.
        public let font: FontAttribute

        /// Attribute holding the ``MarkupFootnote`` given by inline markup.
        public let footnote: FootnoteAttribute

        /// Attribute holding the ``Gear`` that the text was formatted from.
        public let gear: GearAttribute

        /// Attribute holding the ``Habitat`` that the text was formatted from.
        public let habitat: HabitatAttribute

        /// Attribute holding the ``HazardType`` that the text was formatted from.
        public let hazardType: HazardTypeAttribute

        /// Attribute holding the highlight color given by inline markup.
        public let highlightColor: HighlightColorAttribute

        /// Attribute holding the ``HitPoints`` that the text was formatted from.
        public let hitPoints: HitPointsAttribute

        /// Attribute holding the ``MarkupHomebrew`` given by inline markup.
        public let homebrew: HomebrewAttribute

        /// Attribute holding the ``Item/Armor`` that the text was formatted from.
        public let itemArmor: ItemArmorAttribute

        /// Attribute holding the ``Item/Attunement`` that the text was formatted from.
        public let itemAttunement: ItemAttunementAttribute

        /// Attribute holding the ``Item/Classification`` that the text was formatted from.
        public let itemClassification: ItemClassificationAttribute

        /// Attribute holding the ``Item/Dimensions`` that the text was formatted from.
        public let itemDimensions: ItemDimensionsAttribute

        /// Attribute holding the ``ItemMastery`` that the text was formatted from.
        public let itemMastery: ItemMasteryAttribute

        /// Attribute holding the ``ItemProperty`` that the text was formatted from.
        public let itemProperty: ItemPropertyAttribute

        /// Attribute holding the ``Item/Transport`` that the text was formatted from.
        public let itemTransport: ItemTransportAttribute

        /// Attribute holding the ``Item/Weight`` that the text was formatted from.
        public let itemWeight: ItemWeightAttribute

        /// Attribute holding the ``MarkupLabel`` given by inline markup.
        public let label: LabelAttribute

        /// Attribute holding the ``Language`` that the text was formatted from.
        public let language: LanguageAttribute

        /// Attribute holding the ``Language/LanguageType`` that the text was formatted from.
        public let languageType: LanguageTypeAttribute

        /// Attribute holding the ``Movement`` that the text was formatted from.
        public let movement: MovementAttribute

        /// Attribute holding the ``OptionalFeatureType`` that the text was formatted from.
        public let optionalFeatureType: OptionalFeatureTypeAttribute

        /// Attribute holding the ``Ordinal`` that the text was formatted from.
        public let ordinal: OrdinalAttribute

        /// Attribute holding the ``Passive`` that the text was formatted from.
        public let passive: PassiveAttribute

        /// Attribute holding the ``Prerequisite`` that the text was formatted from.
        public let prerequisite: PrerequisiteAttribute

        /// Attribute holding the ``ProficiencyBonus`` that the text was formatted from.
        public let proficiencyBonus: ProficiencyBonusAttribute

        /// Attribute holding the cost in psi points that the text was formatted from.
        public let psiCost: PsiCostAttribute

        /// Attribute holding the ``Psionic/Mode/Concentration`` that the text was formatted from.
        public let psionicConcentration: PsionicConcentrationAttribute

        /// Attribute holding the ``Psionic/Order`` that the text was formatted from.
        public let psionicOrder: PsionicOrderAttribute

        /// Attribute holding the ``Psionic/PsionicType`` that the text was formatted from.
        public let psionicType: PsionicTypeAttribute

        /// Attribute holding the ``Rarity`` that the text was formatted from.
        public let rarity: RarityAttribute

        /// Attribute holding the ``Recipe/Servings`` that the text was formatted from.
        public let recipeServings: RecipeServingsAttribute

        /// Attribute holding the time in minutes that the text was formatted from.
        public let recipeTime: RecipeTimeAttribute

        /// Attribute holding the ``Recipe/TimeType`` that the text was formatted from.
        public let recipeTimeType: RecipeTimeTypeAttribute

        /// Attribute holding the ``MarkupReference`` given by inline markup.
        public let reference: ReferenceAttribute

        /// Attribute holding the ``Resource`` that the text was formatted from.
        public let resource: ResourceAttribute

        /// Attribute holding the ``ResourceCost`` that the text was formatted from.
        public let resourceCost: ResourceCostAttribute

        /// Attribute holding the ``Reward/RewardType`` that the text was formatted from.
        public let rewardType: RewardTypeAttribute

        /// Attribute holding the ``MarkupRoll`` that tapping the text rolls.
        public let roll: RollAttribute

        /// Attribute holding the ``Rule/RuleType`` that the text was formatted from.
        public let ruleType: RuleTypeAttribute

        /// Attribute holding the ``Sense`` that the text was formatted from.
        public let sense: SenseAttribute

        /// Attribute holding the ``SenseRange`` that the text was formatted from.
        public let senseRange: SenseRangeAttribute

        /// Attribute holding the ``SidekickType`` that the text was formatted from.
        public let sidekickType: SidekickTypeAttribute

        /// Attribute holding the ``Size`` that the text was formatted from.
        public let size: SizeAttribute

        /// Attribute holding the ``Sizes`` that the text was formatted from.
        public let sizes: SizesAttribute

        /// Attribute holding the ``Skill`` that the text was formatted from.
        public let skill: SkillAttribute

        /// Attribute holding the ``Speed`` that the text was formatted from.
        public let speed: SpeedAttribute

        /// Attribute holding the ``Speeds`` that the text was formatted from.
        public let speeds: SpeedsAttribute

        /// Attribute holding the ``Spell/Component`` that the text was formatted from.
        public let spellComponent: SpellComponentAttribute

        /// Attribute holding the spell level that the text was formatted from.
        public let spellLevel: SpellLevelAttribute

        /// Attribute holding the ``SpellSchool`` that the text was formatted from.
        public let spellSchool: SpellSchoolAttribute

        /// Attribute holding the ``SpellSchool/Subschool`` that the text was formatted from.
        public let spellSubschool: SpellSubschoolAttribute

        /// Attribute holding the ``Susceptible`` that the text was formatted from.
        public let susceptible: SusceptibleAttribute

        /// Attribute holding the ``Entry/Table/Cell/Roll`` that the text was formatted from.
        public let tableRoll: TableRollAttribute

        /// Attribute holding the ``Tag`` that the text was formatted from.
        public let tag: TagAttribute

        /// Attribute holding the ``Telepathy`` that the text was formatted from.
        public let telepathy: TelepathyAttribute

        /// Attribute holding the ``MarkupTextStyle`` given by inline markup.
        public let textStyle: TextStyleAttribute

        /// Attribute holding the ``ThreatRating`` that the text was formatted from.
        public let threatRating: ThreatRatingAttribute

        /// Attribute holding the ``Tool`` that the text was formatted from.
        public let tool: ToolAttribute

        /// Attribute holding the tooltip given by inline markup.
        public let tooltip: TooltipAttribute

        /// Attribute holding the ``TrapType`` that the text was formatted from.
        public let trapType: TrapTypeAttribute

        /// Attribute holding the ``Treasure`` that the text was formatted from.
        public let treasure: TreasureAttribute

        /// Attribute holding the ``MarkupUnit`` given by inline markup.
        public let unit: UnitAttribute

        /// Attribute holding the name of a variable in inline markup.
        public let variable: VariableAttribute

        /// Attribute holding the ``Vehicle/Capacity`` that the text was formatted from.
        public let vehicleCapacity: VehicleCapacityAttribute

        /// Attribute holding the ``Vehicle/Cargo`` that the text was formatted from.
        public let vehicleCargo: VehicleCargoAttribute

        /// Attribute holding the ``Vehicle/Dimensions`` that the text was formatted from.
        public let vehicleDimensions: VehicleDimensionsAttribute

        /// Attribute holding the ``Vehicle/HitPoints`` that the text was formatted from.
        public let vehicleHitPoints: VehicleHitPointsAttribute

        /// Attribute holding the ``Vehicle/Pace`` that the text was formatted from.
        public let vehiclePace: VehiclePaceAttribute

        /// Attribute holding the ``Vehicle/Station/Cost`` that the text was formatted from.
        public let vehicleStationCost: VehicleStationCostAttribute

        /// Attribute holding the ``Vehicle/Terrain`` that the text was formatted from.
        public let vehicleTerrain: VehicleTerrainAttribute

        /// Attribute holding the ``VehicleUpgradeType`` that the text was formatted from.
        public let vehicleUpgradeType: VehicleUpgradeTypeAttribute

        /// Attribute holding the ``Item/WeaponDamage`` that the text was formatted from.
        public let weaponDamage: WeaponDamageAttribute
    }

    /// Attributes for text formatted from FifthEdition types and inline markup.
    var fifthEditionAttributes: FifthEditionAttributes.Type {
        FifthEditionAttributes.self
    }

    /// Attributes for text formatted from the stats of a ``Creature``.
    var creature: FifthEditionAttributes.CreatureAttributes.Type {
        FifthEditionAttributes.CreatureAttributes.self
    }
}

public extension AttributeDynamicLookup {
    /// Returns the attribute key for a member of ``AttributeScopes/FifthEditionAttributes``.
    subscript<T: AttributedStringKey>(dynamicMember _: KeyPath<AttributeScopes.FifthEditionAttributes, T>) -> T {
        self[T.self]
    }
}
