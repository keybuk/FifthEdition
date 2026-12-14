//
//  AttributeScopes.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/7/26.
//

import Foundation

public extension AttributeScopes {
    struct FifthEditionAttributes: AttributeScope {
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

            public enum SenseAttribute: AttributedStringKey {
                public typealias Value = Creature.Sense
                public static let name = "Creature.Sense"
            }

            public enum SidekickAttribute: AttributedStringKey {
                public typealias Value = Creature.Sidekick
                public static let name = "Creature.Sidekick"
            }

            public enum SidekickLevelAttribute: AttributedStringKey {
                public typealias Value = Int
                public static let name = "SidekickLevel"
            }

            public enum SizesAttribute: AttributedStringKey {
                public typealias Value = Creature.Sizes
                public static let name = "Creature.Sizes"
            }

            public enum SkillsAttribute: AttributedStringKey {
                public typealias Value = Creature.Skills
                public static let name = "Creature.Skills"
            }

            public enum SpeedsAttribute: AttributedStringKey {
                public typealias Value = Creature.Speeds
                public static let name = "Creature.Speeds"
            }

            public enum ToolsAttribute: AttributedStringKey {
                public typealias Value = Creature.Tools
                public static let name = "Creature.Tools"
            }

            public enum TypesAttribute: AttributedStringKey {
                public typealias Value = Creature.Types
                public static let name = "Creature.Types"
            }

            public let alignment: AlignmentAttribute
            public let alignments: AlignmentsAttribute
            public let challenge: ChallengeAttribute
            public let challengeEncounter: ChallengeEncounterAttribute
            public let languages: LanguagesAttribute
            public let resources: ResourcesAttribute
            public let savingThrows: SavingThrowsAttribute
            public let sense: SenseAttribute
            public let sidekick: SidekickAttribute
            public let sidekickLevel: SidekickLevelAttribute
            public let sizes: SizesAttribute
            public let skills: SkillsAttribute
            public let speeds: SpeedsAttribute
            public let tools: ToolsAttribute
            public let types: TypesAttribute
        }

        public enum AbilityAttribute: AttributedStringKey {
            public typealias Value = Ability
            public static let name = "Ability"
        }

        public enum AbilityModifierAttribute: AttributedStringKey {
            public typealias Value = AbilityModifier
            public static let name = "AbilityModifier"
        }

        public enum AbilityScoreAttribute: AttributedStringKey {
            public typealias Value = AbilityScore
            public static let name = "AbilityScore"
        }

        public enum AlignmentAttribute: AttributedStringKey {
            public typealias Value = Alignment
            public static let name = "Alignment"
        }

        public enum ArmorClassAttribute: AttributedStringKey {
            public typealias Value = ArmorClass
            public static let name = "ArmorClass"
        }

        public enum ChallengeRatingAttribute: AttributedStringKey {
            public typealias Value = ChallengeRating
            public static let name = "ChallengeRating"
        }

        public enum ConditionAttribute: AttributedStringKey {
            public typealias Value = Condition
            public static let name = "Condition"
        }

        public enum CreatureTypeAttribute: AttributedStringKey {
            public typealias Value = CreatureType
            public static let name = "CreatureType"
        }

        public enum DamageAttribute: AttributedStringKey {
            public typealias Value = Damage
            public static let name = "Damage"
        }

        public enum DiceAttribute: AttributedStringKey {
            public typealias Value = Dice
            public static let name = "Dice"
        }

        public enum DiceNotationAttribute: AttributedStringKey {
            public typealias Value = DiceNotation
            public static let name = "DiceNotation"
        }

        public enum DieAttribute: AttributedStringKey {
            public typealias Value = Die
            public static let name = "Die"
        }

        public enum ExperiencePointsAttribute: AttributedStringKey {
            public typealias Value = ExperiencePoints
            public static let name = "ExperiencePoints"
        }

        public enum GearAttribute: AttributedStringKey {
            public typealias Value = Gear
            public static let name = "Gear"
        }

        public enum HabitatAttribute: AttributedStringKey {
            public typealias Value = Habitat
            public static let name = "Habitat"
        }

        public enum HitPointsAttribute: AttributedStringKey {
            public typealias Value = HitPoints
            public static let name = "HitPoints"
        }

        public enum LanguageAttribute: AttributedStringKey {
            public typealias Value = Language
            public static let name = "Language"
        }

        public enum MovementAttribute: AttributedStringKey {
            public typealias Value = Movement
            public static let name = "Movement"
        }

        public enum PassiveAttribute: AttributedStringKey {
            public typealias Value = Passive
            public static let name = "Passive"
        }

        public enum ProficiencyBonusAttribute: AttributedStringKey {
            public typealias Value = ProficiencyBonus
            public static let name = "ProficiencyBonus"
        }

        public enum ResourceAttribute: AttributedStringKey {
            public typealias Value = Resource
            public static let name = "Resource"
        }

        public enum SenseAttribute: AttributedStringKey {
            public typealias Value = Sense
            public static let name = "Sense"
        }

        public enum SidekickTypeAttribute: AttributedStringKey {
            public typealias Value = SidekickType
            public static let name = "SidekickType"
        }

        public enum SizeAttribute: AttributedStringKey {
            public typealias Value = Size
            public static let name = "Size"
        }

        public enum SkillAttribute: AttributedStringKey {
            public typealias Value = Skill
            public static let name = "Skill"
        }

        public enum SpeedAttribute: AttributedStringKey {
            public typealias Value = Speed
            public static let name = "Speed"
        }

        public enum SusceptibleAttribute: AttributedStringKey {
            public typealias Value = Susceptible
            public static let name = "Susceptible"
        }

        public enum TagAttribute: AttributedStringKey {
            public typealias Value = Tag
            public static let name = "Tag"
        }

        public enum TelepathyAttribute: AttributedStringKey {
            public typealias Value = Telepathy
            public static let name = "Telepathy"
        }

        public enum ToolAttribute: AttributedStringKey {
            public typealias Value = Tool
            public static let name = "Tool"
        }

        public enum TreasureAttribute: AttributedStringKey {
            public typealias Value = Treasure
            public static let name = "Treasure"
        }

        public let ability: AbilityAttribute
        public let abilityModifier: AbilityModifierAttribute
        public let abilityScore: AbilityScoreAttribute
        public let alignment: AlignmentAttribute
        public let armorClass: ArmorClassAttribute
        public let challengeRating: ChallengeRatingAttribute
        public let condition: ConditionAttribute
        public let creatureType: CreatureTypeAttribute
        public let damage: DamageAttribute
        public let dice: DiceAttribute
        public let diceNotation: DiceNotationAttribute
        public let die: DieAttribute
        public let experiencePoints: ExperiencePointsAttribute
        public let gear: GearAttribute
        public let habitat: HabitatAttribute
        public let hitPoints: HitPointsAttribute
        public let language: LanguageAttribute
        public let movement: MovementAttribute
        public let passive: PassiveAttribute
        public let proficiencyBonus: ProficiencyBonusAttribute
        public let resource: ResourceAttribute
        public let sense: SenseAttribute
        public let sidekickType: SidekickTypeAttribute
        public let size: SizeAttribute
        public let skill: SkillAttribute
        public let speed: SpeedAttribute
        public let susceptible: SusceptibleAttribute
        public let tag: TagAttribute
        public let telepathy: TelepathyAttribute
        public let tool: ToolAttribute
        public let treasure: TreasureAttribute
    }

    var fifthEditionAttributes: FifthEditionAttributes.Type {
        FifthEditionAttributes.self
    }

    var creature: FifthEditionAttributes.CreatureAttributes.Type {
        FifthEditionAttributes.CreatureAttributes.self
    }
}

public extension AttributeDynamicLookup {
    subscript<T: AttributedStringKey>(dynamicMember _: KeyPath<AttributeScopes.FifthEditionAttributes, T>) -> T {
        self[T.self]
    }
}
