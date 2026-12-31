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
    /// Action that can be taken in combat.
    public static var action: Self

    /// Adventure.
    public static var adventure: Self

    /// Contents of an adventure.
    public static var adventureData: Self

    /// Table of art objects of one value.
    @Option("artObjects") public static var artObjectTable: Self

    /// Character background.
    public static var background: Self

    /// Descriptive text and images for a background.
    public static var backgroundFluff: Self

    /// Base item, such as a weapon or armor, that magic variants apply to.
    @Option("baseitem") public static var baseItem: Self

    /// Bastion facility.
    @Option("facility") public static var bastionFacility: Self

    /// Descriptive text and images for a bastion facility.
    @Option("facilityFluff") public static var bastionFacilityFluff: Self

    /// Book.
    public static var book: Self

    /// Contents of a book.
    public static var bookData: Self

    /// Boon granted by a supernatural being.
    public static var boon: Self

    /// Card in a deck.
    public static var card: Self

    /// Other character creation option.
    @Option("charoption") public static var characterOption: Self

    /// Descriptive text and images for a character creation option.
    @Option("charoptionFluff") public static var characterOptionFluff: Self

    /// Citation of a source.
    public static var citation: Self

    /// Character class.
    public static var `class`: Self

    /// Feature of a class.
    public static var classFeature: Self

    /// Descriptive text and images for a class.
    public static var classFluff: Self

    /// Condition.
    public static var condition: Self

    /// Descriptive text and images for a condition.
    public static var conditionFluff: Self

    /// Creature.
    @Option("monster") public static var creature: Self

    /// Descriptive text and images for a creature.
    @Option("monsterFluff") public static var creatureFluff: Self

    /// Template applied to a creature.
    @Option("monsterTemplate") public static var creatureTemplate: Self

    /// Crochet pattern.
    public static var crochetPattern: Self

    /// Descriptive text and images for a crochet pattern.
    public static var crochetPatternFluff: Self

    /// Cult.
    public static var cult: Self

    /// Deck of cards.
    public static var deck: Self

    /// Deity.
    public static var deity: Self

    /// Disease.
    public static var disease: Self

    /// Descriptive text and images for a disease.
    public static var diseaseFluff: Self

    /// Treasure hoard of a dragon.
    @Option("dragon") public static var dragonHoard: Self

    /// Shape of an encounter.
    public static var encounterShape: Self

    /// Group of tables of encounters.
    @Option("encounter") public static var encounterTableGroup: Self

    /// Feat.
    public static var feat: Self

    /// Descriptive text and images for a feat.
    public static var featFluff: Self

    /// Table of gemstones of one value.
    @Option("gems") public static var gemstoneTable: Self

    /// Hazard.
    public static var hazard: Self

    /// Descriptive text and images for a hazard.
    public static var hazardFluff: Self

    /// Treasure that a single creature carries.
    @Option("individual") public static var individualTreasure: Self

    /// Item.
    public static var item: Self

    /// Descriptive text shared by items.
    public static var itemEntry: Self

    /// Descriptive text and images for an item.
    public static var itemFluff: Self

    /// Group of related items.
    public static var itemGroup: Self

    /// Weapon mastery property.
    public static var itemMastery: Self

    /// Property of an item.
    public static var itemProperty: Self

    /// Type of item.
    public static var itemType: Self

    /// Additional descriptive text for a type of item.
    public static var itemTypeAdditionalEntries: Self

    /// Language.
    public static var language: Self

    /// Descriptive text and images for a language.
    public static var languageFluff: Self

    /// Lair actions and regional effects shared by a group of legendary creatures.
    public static var legendaryGroup: Self

    /// Template applied to a legendary group.
    public static var legendaryGroupTemplate: Self

    /// Table of magic items.
    @Option("magicItems") public static var magicItemTable: Self

    /// Magic variant that applies to a base item.
    @Option("magicvariant") public static var magicVariant: Self

    /// Creature trait for use when creating homebrew.
    public static var makebrewCreatureTrait: Self

    /// Group of tables of names.
    @Option("name") public static var nameTableGroup: Self

    /// Object.
    public static var object: Self

    /// Descriptive text and images for an object.
    public static var objectFluff: Self

    /// Optional feature, such as an eldritch invocation or fighting style.
    @Option("optionalfeature") public static var optionalFeature: Self

    /// Descriptive text and images for an optional feature.
    @Option("optionalfeatureFluff") public static var optionalFeatureFluff: Self

    /// Psionic talent or discipline.
    public static var psionic: Self

    /// Recipe.
    public static var recipe: Self

    /// Descriptive text and images for a recipe.
    public static var recipeFluff: Self

    /// Reward, such as a blessing or charm.
    public static var reward: Self

    /// Descriptive text and images for a reward.
    public static var rewardFluff: Self

    /// Rule, including optional and variant rules.
    @Option("variantrule") public static var rule: Self

    /// Script that languages are written in.
    ///
    /// The schema has no entity for scripts, so this is named for where the data lists them.
    @Option("languageScript") public static var script: Self

    /// Sense.
    public static var sense: Self

    /// Skill.
    public static var skill: Self

    /// Species, known as a race in the 2014 rules.
    @Option("race") public static var species: Self

    /// Feature of a species.
    @Option("raceFeature") public static var speciesFeature: Self

    /// Descriptive text and images for a species.
    @Option("raceFluff") public static var speciesFluff: Self

    /// Spell.
    public static var spell: Self

    /// Descriptive text and images for a spell.
    public static var spellFluff: Self

    /// Status.
    public static var status: Self

    /// Descriptive text and images for a status.
    public static var statusFluff: Self

    /// Subclass.
    public static var subclass: Self

    /// Feature of a subclass.
    public static var subclassFeature: Self

    /// Descriptive text and images for a subclass.
    public static var subclassFluff: Self

    /// Subspecies, known as a subrace in the 2014 rules.
    @Option("subrace") public static var subspecies: Self

    /// Table.
    public static var table: Self

    /// Trap.
    public static var trap: Self

    /// Descriptive text and images for a trap.
    public static var trapFluff: Self

    /// Treasure amassed by a group of creatures.
    @Option("hoard") public static var treasureHoard: Self

    /// Vehicle.
    public static var vehicle: Self

    /// Descriptive text and images for a vehicle.
    public static var vehicleFluff: Self

    /// Upgrade for a vehicle.
    public static var vehicleUpgrade: Self
}

public extension Entity {
    /// Whether this is the descriptive text and images for another entity.
    var isFluff: Bool {
        rawValue.hasSuffix("Fluff")
    }
}
