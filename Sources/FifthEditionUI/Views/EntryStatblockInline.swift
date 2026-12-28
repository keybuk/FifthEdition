//
//  EntryStatblockInline.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import SwiftUI

/// View displaying a statblock whose content is in the entry.
///
/// The content is displayed in the format of its own edition, in a frame unless the statblock has the `inset` style.
///
/// A statblock that is a copy has only the properties that differ from its parent, which the entry doesn't have. Its
/// name is displayed instead, as a link to the parent.
struct EntryStatblockInline: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Statblock to display.
    private let statblock: Entry.StatblockInline

    /// Creates a view displaying a statblock.
    /// - Parameter statblock: Statblock to display.
    init(_ statblock: Entry.StatblockInline) {
        self.statblock = statblock
    }

    var body: some View {
        let name = statblock.statblock.content.name
        if let parent = statblock.copyOf {
            let reference = Entry.Statblock(
                name: parent.name,
                source: parent.source,
                tag: statblock.statblock.entity,
                displayName: name,
            )
            Text("\(reference, style: markupStyle, locale: locale)", bundle: .module)
        } else {
            StatblockFrame(
                name,
                style: statblock.style,
                isCollapsible: statblock.collapsed == true,
                hasBorder: statblock.style != .inset,
            ) {
                VStack(alignment: .leading) {
                    content
                }
            }
        }
    }

    /// Views displaying the stats and description of the content.
    @ViewBuilder
    private var content: some View {
        switch statblock.statblock {
        case let .action(rules):
            RulesEntry(rules)
        case let .background(background):
            BackgroundStats(background: background)
            BackgroundEntries(background: background)
        case let .boon(boon):
            BoonStats(boon: boon)
            BoonEntries(boon: boon)
        case let .characterOption(option):
            CharacterOptionStats(option: option)
            CharacterOptionEntries(option: option)
        case let .condition(rules):
            RulesEntry(rules)
        case let .creature(creature):
            CreatureStats(creature: creature)
            CreatureEntries(creature: creature)
        case let .cult(cult):
            CultStats(cult: cult)
            CultEntries(cult: cult)
        case let .deity(deity):
            DeityStats(deity: deity)
            DeityEntries(deity: deity)
        case let .disease(rules):
            RulesEntry(rules)
        case let .feat(feat):
            FeatStats(feat: feat)
            FeatEntries(feat: feat)
        case let .hazard(hazard):
            HazardStats(hazard: hazard)
            HazardEntries(hazard: hazard)
        case let .item(item):
            ItemStats(item: item)
            ItemEntries(item: item)
        case let .language(rules):
            RulesEntry(rules)
        case let .legendaryGroup(legendaryGroup):
            Text("\(legendaryGroup.name)", bundle: .module)
                .contentHeading(edition: legendaryGroup.edition)
            LegendaryGroupEntries(legendaryGroup: legendaryGroup)
        case let .object(object):
            ObjectStats(object: object)
            ObjectEntries(object: object)
        case let .optionalFeature(feature):
            OptionalFeatureStats(feature: feature)
            OptionalFeatureEntries(feature: feature)
        case let .psionic(psionic):
            PsionicStats(psionic: psionic)
            PsionicEntries(psionic: psionic)
        case let .recipe(recipe):
            RecipeStats(recipe: recipe)
            RecipeEntries(recipe: recipe)
        case let .reward(reward):
            RewardStats(reward: reward)
            RewardEntries(reward: reward)
        case let .rule(rule):
            RulesEntry(rule)
        case let .sense(rules):
            RulesEntry(rules)
        case let .skill(rules):
            RulesEntry(rules)
        case let .species(species):
            SpeciesStats(species: species)
            SpeciesEntries(species: species)
        case let .spell(spell):
            SpellStats(spell: spell)
            SpellEntries(spell: spell)
        case let .status(rules):
            RulesEntry(rules)
        case let .table(table):
            TableView(table: table)
        case let .trap(trap):
            TrapStats(trap: trap)
            TrapEntries(trap: trap)
        case let .vehicle(vehicle):
            VehicleStats(vehicle: vehicle)
            VehicleEntries(vehicle: vehicle)
        case let .vehicleUpgrade(vehicleUpgrade):
            VehicleUpgradeStats(vehicleUpgrade: vehicleUpgrade)
            VehicleUpgradeEntries(vehicleUpgrade: vehicleUpgrade)
        }
    }
}

#Preview("Statblocks") {
    ScrollView {
        VStack(alignment: .leading, spacing: 16) {
            EntryStatblockInline(.init(.reward(Reward(
                name: "Charm of the Owlbear",
                source: "HB",
                type: .charm,
                entries: ["While you have this charm, owlbears are pleased to see you. They show it by hugging."],
            ))))

            EntryStatblockInline(.init(.condition(Condition.Rules(
                name: "Hugged",
                source: "HB",
                entries: ["A hugged creature is {@condition grappled|XPHB}, and reluctant to complain about it."],
            )), style: .inset))
        }
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .frame(width: 600, height: 500)
    .padding()
}

#Preview("Collapsed") {
    ScrollView {
        EntryStatblockInline(.init(.condition(Condition.Rules(
            name: "Hugged",
            source: "HB",
            entries: ["A hugged creature is {@condition grappled|XPHB}, and reluctant to complain about it."],
        )), collapsed: true))
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .frame(width: 400, height: 200)
    .padding()
}

#Preview("Copy") {
    @Previewable @State var opened: MarkupReference?

    EntryStatblockInline(.init(
        .creature(Creature(name: "Owlbear (Affectionate)", source: "HB")),
        copyOf: "Owlbear|XMM",
    ))
    .tint(.statBlock)
    .padding()
    .onOpenReference { opened = $0 }
    .popover(item: $opened) { reference in
        Text(verbatim: String(describing: reference))
            .padding()
    }
}
