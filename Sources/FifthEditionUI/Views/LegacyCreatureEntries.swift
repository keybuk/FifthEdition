//
//  LegacyCreatureEntries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import FifthEdition
import SwiftUI

/// View displaying a legacy Creature's traits and actions.
///
/// A ``LegacyCreatureEntries`` view displays the part of a stat block beneath the creature's statistics, in the
/// format used in the 2014 5e edition books: its traits without a heading, then its actions, bonus actions,
/// reactions, legendary actions, and mythic actions, each under a heading, then the lair actions and regional
/// effects of its legendary group, and then its variants and its footer. Spellcasting is displayed in the section
/// that it names. Each variant is displayed in a box.
///
/// Together with ``LegacyCreatureStats`` it makes a complete stat block:
/// ```swift
/// VStack(alignment: .leading) {
///     LegacyCreatureStats(creature: creature)
///     LegacyCreatureEntries(creature: creature)
/// }
/// .tint(.legacyStatBlock)
/// ```
///
/// ## Styling
/// The heading of each section, and the names of traits and actions, follow the styling of ``EntryView``: headings
/// use the active ``tint(_:)`` color, and inline markup is displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``.
public struct LegacyCreatureEntries: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Creature to display.
    private let creature: Creature

    /// Legendary group that the creature refers to, or `nil` when it has none.
    private let legendaryGroup: LegendaryGroup?

    /// Creates a view of a legacy creature's traits and actions.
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
            let traits = creature.sortedTraits
            if !traits.isEmpty {
                EntryView(traits)
            }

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

        let usesText = if uses == 1 {
            String(localized: "\(uses) legendary action", bundle: .module, locale: locale)
        } else {
            String(localized: "\(uses) legendary actions", bundle: .module, locale: locale)
        }

        // A named creature is referred to as "they", and others as "it".
        let takesText = if lairUses != uses, let condition = creature.legendaryActionsLairCondition {
            String(
                localized: "\(capitalizedName) can take \(usesText) (or \(lairUses) when \(condition)), choosing from the options below.",
                bundle: .module,
                locale: locale,
            )
        } else if lairUses != uses, creature.isNamedCreature {
            String(
                localized: "\(capitalizedName) can take \(usesText) (or \(lairUses) when in their lair), choosing from the options below.",
                bundle: .module,
                locale: locale,
            )
        } else if lairUses != uses {
            String(
                localized: "\(capitalizedName) can take \(usesText) (or \(lairUses) when in its lair), choosing from the options below.",
                bundle: .module,
                locale: locale,
            )
        } else {
            String(localized: "\(capitalizedName) can take \(usesText), choosing from the options below.",
                   bundle: .module,
                   locale: locale)
        }

        let actionsText = String(
            localized: "Only one legendary action can be used at a time and only at the end of another creature's turn.",
            bundle: .module,
            locale: locale,
        )

        let regainsText = if creature.isNamedCreature {
            String(localized: "\(capitalizedName) regains spent legendary actions at the start of their turn.",
                   bundle: .module,
                   locale: locale)
        } else {
            String(localized: "\(capitalizedName) regains spent legendary actions at the start of its turn.",
                   bundle: .module,
                   locale: locale)
        }

        return .string("\(takesText) \(actionsText) \(regainsText)")
    }
}

#Preview {
    let creature = Creature(
        name: "Adult Red Dragon",
        source: "MM",
        size: [.huge],
        type: [.dragon],
        alignment: [.chaoticEvil],
        spellcasting: [
            Spellcasting(
                "Innate Spellcasting",
                headerEntries: [
                    .string("The dragon's innate spellcasting ability is Charisma (spell save {@dc 19}). It can "
                        + "innately cast the following spells, requiring no material components:"),
                ],
                spells: [
                    .will: [.always: ["{@spell detect magic}"]],
                    .daily: [.uses(1, each: true): ["{@spell fireball}"]],
                ],
            ),
        ],
        trait: [
            .init("Legendary Resistance (3/Day)", entries: [
                "If the dragon fails a saving throw, it can choose to succeed instead.",
            ]),
        ],
        action: [
            .init("Multiattack", entries: [
                .string("The dragon can use its Frightful Presence. It then makes three attacks: one with its bite "
                    + "and two with its claws."),
            ]),
            .init("Bite", entries: [
                .string("{@atk mw} {@hit 14} to hit, reach 10 ft., one target. {@h}19 ({@damage 2d10 + 8}) piercing "
                    + "damage plus 7 ({@damage 2d6}) fire damage."),
            ]),
            .init("Frightful Presence", entries: [
                .string("Each creature of the dragon's choice that is within 120 feet of the dragon and aware of it "
                    + "must succeed on a {@dc 19} Wisdom saving throw or become {@condition frightened} for 1 "
                    + "minute."),
            ]),
        ],
        legendary: [
            .init("Detect", entries: ["The dragon makes a Wisdom ({@skill Perception}) check."]),
            .init("Tail Attack", entries: ["The dragon makes a tail attack."]),
            .init("Wing Attack (Costs 2 Actions)", entries: [
                .string("The dragon beats its wings. Each creature within 10 feet of the dragon must succeed on a "
                    + "{@dc 22} Dexterity saving throw or take 15 ({@damage 2d6 + 8}) bludgeoning damage and be "
                    + "knocked {@condition prone}."),
            ]),
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            LegacyCreatureStats(creature: creature)
            LegacyCreatureEntries(creature: creature)
        }
    }
    .textSelection(.enabled)
    .tint(.legacyStatBlock)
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
            LegacyCreatureStats(creature: creature)
            LegacyCreatureEntries(creature: creature)
        }
    }
    .textSelection(.enabled)
    .tint(.legacyStatBlock)
    .padding()
}
