//
//  AttributeScopes.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/7/26.
//

import Foundation

extension AttributeScopes {
    struct FifthEditionAttributes: AttributeScope {
        struct CreatureAttributes: AttributeScope {
            enum AlignmentAttribute: AttributedStringKey {
                typealias Value = Creature.Alignment
                static let name = "Creature.Alignment"
            }

            enum AlignmentsAttribute: AttributedStringKey {
                typealias Value = Creature.Alignments
                static let name = "Creature.Alignments"
            }

            enum ChallengeAttribute: AttributedStringKey {
                typealias Value = Creature.Challenge
                static let name = "Creature.Challenge"
            }

            enum ChallengeEncounterAttribute: AttributedStringKey {
                typealias Value = Creature.Challenge.Encounter
                static let name = "Creature.Challenge.Encounter"
            }

            enum SidekickAttribute: AttributedStringKey {
                typealias Value = Creature.Sidekick
                static let name = "Creature.Sidekick"
            }

            enum SidekickLevelAttribute: AttributedStringKey {
                typealias Value = Int
                static let name = "SidekickLevel"
            }

            enum SizesAttribute: AttributedStringKey {
                typealias Value = Creature.Sizes
                static let name = "Creature.Sizes"
            }

            enum TypesAttribute: AttributedStringKey {
                typealias Value = Creature.Types
                static let name = "Creature.Types"
            }

            let alignment: AlignmentAttribute
            let alignments: AlignmentsAttribute
            let challenge: ChallengeAttribute
            let challengeEncounter: ChallengeEncounterAttribute
            let sidekick: SidekickAttribute
            let sidekickLevel: SidekickLevelAttribute
            let sizes: SizesAttribute
            let types: TypesAttribute
        }

        enum AlignmentAttribute: AttributedStringKey {
            typealias Value = Alignment
            static let name = "Alignment"
        }

        enum ChallengeRatingAttribute: AttributedStringKey {
            typealias Value = ChallengeRating
            static let name = "ChallengeRating"
        }

        enum CreatureTypeAttribute: AttributedStringKey {
            typealias Value = CreatureType
            static let name = "CreatureType"
        }

        enum DiceAttribute: AttributedStringKey {
            typealias Value = Dice
            static let name = "Dice"
        }

        enum DiceNotationAttribute: AttributedStringKey {
            typealias Value = DiceNotation
            static let name = "DiceNotation"
        }

        enum DieAttribute: AttributedStringKey {
            typealias Value = Die
            static let name = "Die"
        }

        enum ExperiencePointsAttribute: AttributedStringKey {
            typealias Value = ExperiencePoints
            static let name = "ExperiencePoints"
        }

        enum ProficiencyBonusAttribute: AttributedStringKey {
            typealias Value = ProficiencyBonus
            static let name = "ProficiencyBonus"
        }

        enum SidekickTypeAttribute: AttributedStringKey {
            typealias Value = SidekickType
            static let name = "SidekickType"
        }

        enum SizeAttribute: AttributedStringKey {
            typealias Value = Size
            static let name = "Size"
        }

        enum TagAttribute: AttributedStringKey {
            typealias Value = Tag
            static let name = "Tag"
        }

        let alignment: AlignmentAttribute
        let challengeRating: ChallengeRatingAttribute
        let creatureType: CreatureTypeAttribute
        let dice: DiceAttribute
        let diceNotation: DiceNotationAttribute
        let die: DieAttribute
        let experiencePoints: ExperiencePointsAttribute
        let proficiencyBonus: ProficiencyBonusAttribute
        let sidekickType: SidekickTypeAttribute
        let size: SizeAttribute
        let tag: TagAttribute
    }

    var fifthEditionAttributes: FifthEditionAttributes.Type {
        FifthEditionAttributes.self
    }

    var creature: FifthEditionAttributes.CreatureAttributes.Type {
        FifthEditionAttributes.CreatureAttributes.self
    }
}

extension AttributeDynamicLookup {
    subscript<T: AttributedStringKey>(dynamicMember _: KeyPath<AttributeScopes.FifthEditionAttributes, T>) -> T {
        self[T.self]
    }
}
