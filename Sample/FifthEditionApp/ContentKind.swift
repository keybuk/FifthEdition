//
//  ContentKind.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

/// Kind of content that a window can display.
enum ContentKind: Equatable, Hashable, Sendable {
    /// Actions.
    case actions

    /// Adventures.
    case adventures

    /// Backgrounds.
    case backgrounds

    /// Bastion facilities.
    case bastionFacilities

    /// Books.
    case books

    /// Boons.
    case boons

    /// Cards.
    case cards

    /// Character options.
    case characterOptions

    /// Classes.
    case classes

    /// Conditions.
    case conditions

    /// Creatures.
    case creatures

    /// Cults.
    case cults

    /// Decks of cards.
    case decks

    /// Deities.
    case deities

    /// Diseases.
    case diseases

    /// Encounter tables.
    case encounterTables

    /// Feats.
    case feats

    /// Hazards.
    case hazards

    /// Weapon masteries.
    case itemMasteries

    /// Item properties.
    case itemProperties

    /// Items.
    case items

    /// Languages.
    case languages

    /// Legendary groups.
    case legendaryGroups

    /// Name tables.
    case nameTables

    /// Objects.
    case objects

    /// Optional features.
    case optionalFeatures

    /// Psionics.
    case psionics

    /// Recipes.
    case recipes

    /// Rewards.
    case rewards

    /// Rules.
    case rules

    /// Senses.
    case senses

    /// Skills.
    case skills

    /// Species.
    case species

    /// Spells.
    case spells

    /// Statuses.
    case statuses

    /// Subclasses.
    case subclasses

    /// Tables.
    case tables

    /// Traps.
    case traps

    /// Vehicles.
    case vehicles

    /// Vehicle upgrades.
    case vehicleUpgrades
}
