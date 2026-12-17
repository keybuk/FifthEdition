//
//  Entity.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/25/26.
//

import RawRepresentableOptions

/// Entity described in the schema.
@RawRepresentableOptions
public struct Entity: CaseIterable, Codable, CodingKeyRepresentable, Equatable, Hashable, Sendable {
    private enum Options: String {
        /// Action that can be taken in combat.
        case action

        /// Adventure.
        case adventure

        /// Contents of an adventure.
        case adventureData

        /// Character background.
        case background

        /// Descriptive text and images for a background.
        case backgroundFluff

        /// Base item, such as a weapon or armor, that magic variants apply to.
        case baseitem

        /// Book.
        case book

        /// Contents of a book.
        case bookData

        /// Boon granted by a supernatural being.
        case boon

        /// Card in a deck.
        case card

        /// Other character creation option.
        case charoption

        /// Citation of a source.
        case citation

        /// Character class.
        case `class`

        /// Feature of a class.
        case classFeature

        /// Descriptive text and images for a class.
        case classFluff

        /// Condition.
        case condition

        /// Crochet pattern.
        case crochetPattern

        /// Cult.
        case cult

        /// Deck of cards.
        case deck

        /// Deity.
        case deity

        /// Disease.
        case disease

        /// Descriptive text and images for a disease.
        case diseaseFluff

        /// Shape of an encounter.
        case encounterShape

        /// Bastion facility.
        case facility

        /// Feat.
        case feat

        /// Descriptive text and images for a feat.
        case featFluff

        /// Hazard.
        case hazard

        /// Descriptive text and images for a hazard.
        case hazardFluff

        /// Item.
        case item

        /// Descriptive text shared by items.
        case itemEntry

        /// Descriptive text and images for an item.
        case itemFluff

        /// Group of related items.
        case itemGroup

        /// Weapon mastery property.
        case itemMastery

        /// Property of an item.
        case itemProperty

        /// Type of item.
        case itemType

        /// Additional descriptive text for a type of item.
        case itemTypeAdditionalEntries

        /// Language.
        case language

        /// Descriptive text and images for a language.
        case languageFluff

        /// Lair actions and regional effects shared by a group of legendary creatures.
        case legendaryGroup

        /// Magic variant that applies to a base item.
        case magicvariant

        /// Creature trait for use when creating homebrew.
        case makebrewCreatureTrait

        /// Creature.
        case monster

        /// Descriptive text and images for a creature.
        case monsterFluff

        /// Template applied to a creature.
        case monsterTemplate

        /// Table of names.
        case name

        /// Object.
        case object

        /// Descriptive text and images for an object.
        case objectFluff

        /// Optional feature, such as an eldritch invocation or fighting style.
        case optionalfeature

        /// Psionic talent or discipline.
        case psionic

        /// Species, known as a race in the 2014 rules.
        case race

        /// Feature of a species.
        case raceFeature

        /// Descriptive text and images for a species.
        case raceFluff

        /// Recipe.
        case recipe

        /// Descriptive text and images for a recipe.
        case recipeFluff

        /// Reward, such as a blessing or charm.
        case reward

        /// Descriptive text and images for a reward.
        case rewardFluff

        /// Sense.
        case sense

        /// Skill.
        case skill

        /// Spell.
        case spell

        /// Descriptive text and images for a spell.
        case spellFluff

        /// Status.
        case status

        /// Subclass.
        case subclass

        /// Feature of a subclass.
        case subclassFeature

        /// Descriptive text and images for a subclass.
        case subclassFluff

        /// Subrace of a species.
        case subrace

        /// Table.
        case table

        /// Trap.
        case trap

        /// Descriptive text and images for a trap.
        case trapFluff

        /// Rule, including optional and variant rules.
        case variantrule

        /// Vehicle.
        case vehicle

        /// Descriptive text and images for a vehicle.
        case vehicleFluff

        /// Upgrade for a vehicle.
        case vehicleUpgrade
    }
}
