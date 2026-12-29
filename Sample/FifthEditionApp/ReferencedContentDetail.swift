//
//  ReferencedContentDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the content of a reference.
struct ReferencedContentDetail: View {
    /// Content to display.
    private let content: ReferencedContent

    /// Creates a view of the content of a reference.
    /// - Parameter content: Content to display.
    init(_ content: ReferencedContent) {
        self.content = content
    }

    var body: some View {
        switch content {
        case let .action(rules): RulesDetail(RulesEntry(rules))
        case let .background(background): BackgroundDetail(background: background)
        case let .bastionFacility(facility): BastionFacilityDetail(facility: facility)
        case let .boon(boon): BoonDetail(boon: boon)
        case let .card(card): CardDetail(card: card)
        case let .characterOption(option): CharacterOptionDetail(option: option)
        case let .classFeature(feature): ClassFeatureDetail(feature: feature)
        case let .condition(rules): RulesDetail(RulesEntry(rules))
        case let .creature(creature): CreatureDetail(creature: creature)
        case let .cult(cult): CultDetail(cult: cult)
        case let .deck(deck): DeckDetail(deck: deck)
        case let .deity(deity): DeityDetail(deity: deity)
        case let .disease(rules): RulesDetail(RulesEntry(rules))
        case let .feat(feat): FeatDetail(feat: feat)
        case let .hazard(hazard): HazardDetail(hazard: hazard)
        case let .item(item): ItemDetail(item: item)
        case let .itemMastery(itemMastery): RulesDetail(RulesEntry(itemMastery))
        case let .itemProperty(itemProperty): RulesDetail(RulesEntry(itemProperty))
        case let .language(rules): RulesDetail(RulesEntry(rules))
        case let .legendaryGroup(legendaryGroup): LegendaryGroupDetail(legendaryGroup: legendaryGroup)
        case let .object(object): ObjectDetail(object: object)
        case let .optionalFeature(feature): OptionalFeatureDetail(feature: feature)
        case let .psionic(psionic): PsionicDetail(psionic: psionic)
        case let .recipe(recipe): RecipeDetail(recipe: recipe)
        case let .reward(reward): RewardDetail(reward: reward)
        case let .rule(rule): RulesDetail(RulesEntry(rule))
        case let .sense(rules): RulesDetail(RulesEntry(rules))
        case let .skill(rules): RulesDetail(RulesEntry(rules))
        case let .species(species): SpeciesDetail(species: species)
        case let .spell(spell): SpellDetail(spell: spell)
        case let .status(rules): RulesDetail(RulesEntry(rules))
        case let .subclass(subclass): SubclassDetail(subclass: subclass)
        case let .subclassFeature(feature): SubclassFeatureDetail(feature: feature)
        case let .table(table): TableDetail(table: table)
        case let .trap(trap): TrapDetail(trap: trap)
        case let .vehicle(vehicle): VehicleDetail(vehicle: vehicle)
        case let .vehicleUpgrade(upgrade): VehicleUpgradeDetail(vehicleUpgrade: upgrade)
        }
    }
}

#Preview {
    ScrollView {
        ReferencedContentDetail(.hazard(Hazard(
            name: "Green Slime",
            source: "XDMG",
            entries: ["This acidic slime devours flesh, organic material, and metal on contact."],
        )))
        .padding()
    }
    .environment(Library())
    .environment(PopoverQueue())
}
