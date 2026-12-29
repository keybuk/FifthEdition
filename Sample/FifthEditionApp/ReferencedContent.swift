//
//  ReferencedContent.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition

/// Content that a reference in markup refers to.
enum ReferencedContent: Equatable, Hashable, Sendable {
    /// Rules for an action.
    case action(Action.Rules)

    /// Background.
    case background(Background)

    /// Facility of a bastion.
    case bastionFacility(BastionFacility)

    /// Boon.
    case boon(Boon)

    /// Card of a deck.
    case card(Card)

    /// Character option.
    case characterOption(CharacterOption)

    /// Feature of a class.
    case classFeature(ClassFeature)

    /// Rules for a condition.
    case condition(Condition.Rules)

    /// Creature.
    case creature(Creature)

    /// Cult.
    case cult(Cult)

    /// Deck of cards.
    case deck(Deck)

    /// Deity.
    case deity(Deity)

    /// Rules for a disease.
    case disease(Disease.Rules)

    /// Feat.
    case feat(Feat)

    /// Hazard.
    case hazard(Hazard)

    /// Item.
    case item(Item)

    /// Rules for a mastery property.
    case itemMastery(ItemMastery.Rules)

    /// Rules for a property of an item.
    case itemProperty(ItemProperty.Rules)

    /// Rules for a language.
    case language(Language.Rules)

    /// Legendary group.
    case legendaryGroup(LegendaryGroup)

    /// Object.
    case object(Object)

    /// Optional feature.
    case optionalFeature(OptionalFeature)

    /// Psionic.
    case psionic(Psionic)

    /// Recipe.
    case recipe(Recipe)

    /// Reward.
    case reward(Reward)

    /// Rule.
    case rule(Rule)

    /// Rules for a sense.
    case sense(Sense.Rules)

    /// Rules for a skill.
    case skill(Skill.Rules)

    /// Species.
    case species(Species)

    /// Spell.
    case spell(Spell)

    /// Rules for a status.
    case status(Status.Rules)

    /// Subclass.
    case subclass(Subclass)

    /// Feature of a subclass.
    case subclassFeature(SubclassFeature)

    /// Table.
    case table(Table)

    /// Trap.
    case trap(Trap)

    /// Vehicle.
    case vehicle(Vehicle)

    /// Vehicle upgrade.
    case vehicleUpgrade(VehicleUpgrade)
}

extension ReferencedContent: Identifiable {
    var id: Self {
        self
    }
}
