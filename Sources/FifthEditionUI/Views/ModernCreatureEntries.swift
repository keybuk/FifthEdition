//
//  ModernCreatureEntries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import FifthEdition
import SwiftUI

/// View displaying a modern Creature's traits and actions.
///
/// A ``ModernCreatureEntries`` view displays the part of a stat block beneath the creature's statistics, in the
/// format used in the 2024 5.5e edition books: its traits, actions, bonus actions, reactions, legendary actions, and
/// mythic actions, each under a heading, then the lair actions and regional effects of its legendary group, and then
/// its variants and its footer. Spellcasting is displayed in the section that it names. Each variant is displayed in
/// a box.
///
/// Together with ``ModernCreatureStats`` it makes a complete stat block:
/// ```swift
/// VStack(alignment: .leading) {
///     ModernCreatureStats(creature: creature)
///     ModernCreatureEntries(creature: creature)
/// }
/// .tint(.statBlock)
/// ```
///
/// ## Styling
/// The heading of each section, and the names of traits and actions, follow the styling of ``EntryView``: headings
/// use the active ``tint(_:)`` color, and inline markup is displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``.
public struct ModernCreatureEntries: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Creature to display.
    private let creature: Creature

    /// Legendary group that the creature refers to, or `nil` when it has none.
    private let legendaryGroup: LegendaryGroup?

    /// Creates a view of a creature's traits and actions.
    ///
    /// - Parameters:
    ///   - creature: Creature to display.
    ///   - legendaryGroup: Legendary group that the creature refers to with ``FifthEdition/Creature/legendaryGroup``,
    ///     or `nil` to display none.
    public init(creature: Creature, legendaryGroup: LegendaryGroup? = nil) {
        self.creature = creature
        self.legendaryGroup = legendaryGroup
    }

    public var body: some View {
        VStack(alignment: .leading) {
            CreatureSection("Traits", entries: creature.sortedTraits)
            CreatureSection("Actions",
                            note: creature.actionNote,
                            header: creature.actionHeader,
                            entries: creature.sortedActions)
            CreatureSection("Bonus Actions",
                            note: creature.bonusNote,
                            header: creature.bonusHeader,
                            entries: creature.sortedBonusActions)
            CreatureSection("Reactions",
                            note: creature.reactionNote,
                            header: creature.reactionHeader,
                            entries: creature.sortedReactions)
            CreatureSection("Legendary Actions",
                            header: legendaryHeader,
                            entries: creature.sortedLegendaryActions,
                            isHangingList: true)
            CreatureSection("Mythic Actions",
                            header: creature.mythicHeader,
                            entries: creature.sortedMythicActions,
                            isHangingList: true)

            if let legendaryGroup {
                LegendaryGroupEntries(legendaryGroup: legendaryGroup)
            }

            if !creature.variants.isEmpty {
                EntryView(creature.variants.map(\.entry))
            }

            if !creature.footer.isEmpty {
                EntryView(creature.footer)
            }
        }
        .idealHeight()
        .entryDepth(.inline)
    }

    /// Entries displayed before the legendary actions.
    private var legendaryHeader: [Entry] {
        if creature.legendaryHeader.isEmpty { [legendaryIntroduction] } else { creature.legendaryHeader }
    }

    /// Text displayed before the legendary actions of a creature that has no header for them.
    private var legendaryIntroduction: Entry {
        let name = creature.shortName
        let capitalizedName = name.prefix(1).uppercased(with: locale) + name.dropFirst()
        let uses = creature.legendaryActions ?? 3
        let lairUses = creature.legendaryActionsLair ?? uses

        let usesText = if lairUses != uses, let condition = creature.legendaryActionsLairCondition {
            String(localized: "Legendary Action Uses: \(uses) (\(lairUses) \(condition)).",
                   bundle: .module,
                   locale: locale)
        } else if lairUses != uses {
            String(localized: "Legendary Action Uses: \(uses) (\(lairUses) in Lair).", bundle: .module, locale: locale)
        } else {
            String(localized: "Legendary Action Uses: \(uses).", bundle: .module, locale: locale)
        }

        let actionsText = String(
            localized: "Immediately after another creature's turn, \(name) can expend a use to take one of the following actions.",
            bundle: .module,
            locale: locale,
        )

        // A named creature is referred to as "they", and others as "it".
        let regainsText = if creature.isNamedCreature {
            String(localized: "\(capitalizedName) regains all expended uses at the start of each of their turns.",
                   bundle: .module,
                   locale: locale)
        } else {
            String(localized: "\(capitalizedName) regains all expended uses at the start of each of its turns.",
                   bundle: .module,
                   locale: locale)
        }

        return .string("{@note \(usesText) \(actionsText) \(regainsText)}")
    }
}

#Preview {
    let creature = Creature(
        name: "Adult Red Dragon",
        source: "XMM",
        size: [.huge],
        type: .init(.dragon, tags: ["chromatic"]),
        alignment: [.chaoticEvil],
        spellcasting: [
            Spellcasting(
                "Spellcasting",
                headerEntries: [
                    .string("The dragon casts one of the following spells, requiring no Material components and "
                        + "using Charisma as the spellcasting ability (spell save {@dc 21}):"),
                ],
                spells: [
                    .will: [.always: ["{@spell Command|XPHB} (level 2 version)", "{@spell Detect Magic|XPHB}"]],
                    .daily: [.uses(1, each: true): ["{@spell Fireball|XPHB} (level 6 version)"]],
                ],
                section: .action,
            ),
        ],
        trait: [
            .init("Legendary Resistance (3/Day, or 4/Day in Lair)", entries: [
                "If the dragon fails a saving throw, it can choose to succeed instead.",
            ]),
        ],
        action: [
            .init("Multiattack", entries: [
                "The dragon makes three Rend attacks. It can replace one attack with a use of Spellcasting.",
            ]),
            .init("Rend", entries: [
                .string("{@atkr m} {@hit 14}, reach 10 ft. {@h}13 ({@damage 1d10 + 8}) Slashing damage plus 5 "
                    + "({@damage 2d4}) Fire damage."),
            ]),
            .init("Fire Breath {@recharge 5}", entries: [
                .string("{@actSave dex} {@dc 21}, each creature in a 60-foot "
                    + "{@variantrule Cone [Area of Effect]|XPHB|Cone}. {@actSaveFail} 59 ({@damage 17d6}) Fire "
                    + "damage. {@actSaveSuccess} Half damage."),
            ]),
        ],
        legendaryActionsLair: 4,
        legendary: [
            .init("Commanding Presence", entries: [
                "The dragon uses Spellcasting to cast {@spell Command|XPHB} (level 2 version).",
            ]),
            .init("Pounce", entries: [
                "The dragon moves up to half its {@variantrule Speed|XPHB}, and it makes one Rend attack.",
            ]),
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            ModernCreatureStats(creature: creature)
            ModernCreatureEntries(creature: creature)
        }
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}

#Preview("With Variants") {
    let creature = Creature(
        name: "Arcanaloth",
        source: "MM",
        size: [.medium],
        type: .init(.fiend, tags: ["yugoloth"]),
        alignment: [.neutralEvil],
        action: [
            .init("Claws", entries: [
                .string("{@atk mw} {@hit 7} to hit, reach 5 ft., one target. {@h}8 ({@damage 2d4 + 3}) slashing "
                    + "damage. The target must make a {@dc 14} Constitution saving throw, taking 10 "
                    + "({@damage 3d6}) poison damage on a failed save, or half as much damage on a successful one."),
            ]),
            .init("Teleport", entries: [
                .string("The arcanaloth magically teleports, along with any equipment it is wearing or carrying, "
                    + "up to 60 feet to an unoccupied space it can see."),
            ]),
        ],
        variants: [
            Creature.Variant(.variant(.init(name: "Yugoloth Summoning", entries: [
                "Some yugoloths have an action option that allows them to summon other yugoloths.",
                .entries(.init(name: "Summon Yugoloth (1/Day)", entries: [
                    "The yugoloth attempts a magical summoning.",
                    .string("An arcanaloth has a {@chance 40|40 percent|40% summoning chance} chance of summoning "
                        + "one arcanaloth."),
                ])),
            ]))),
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            ModernCreatureStats(creature: creature)
            ModernCreatureEntries(creature: creature)
        }
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}
