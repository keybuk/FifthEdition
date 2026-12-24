//
//  CreatureEntries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/19/26.
//

import FifthEdition
import SwiftUI

/// View displaying a Creature's traits and actions in the format of its edition.
///
/// A ``CreatureEntries`` view displays a creature's traits and actions with ``ModernCreatureEntries`` for the modern
/// 5.5e (2024) edition, or with ``LegacyCreatureEntries`` for the legacy 5e (2014) edition.
///
/// The edition is the one inferred from the creature unless another is given, so an app can present every creature
/// in the format of one edition:
/// ```swift
/// CreatureEntries(creature: creature, edition: .modern)
/// ```
///
/// Together with ``CreatureStats`` it makes a complete stat block:
/// ```swift
/// VStack(alignment: .leading) {
///     CreatureStats(creature: creature)
///     CreatureEntries(creature: creature)
/// }
/// .tint(.statBlock)
/// ```
///
/// A legendary creature refers to its lair actions and regional effects, which are displayed when they are given:
/// ```swift
/// CreatureEntries(creature: creature, legendaryGroup: legendaryGroup)
/// ```
///
/// ## Styling
/// The heading of each section, and the names of traits and actions, follow the styling of ``EntryView``: headings
/// use the active ``tint(_:)`` color, and inline markup is displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``.
public struct CreatureEntries: View {
    /// Creature to display.
    private let creature: Creature

    /// Legendary group that the creature refers to, or `nil` when it has none.
    private let legendaryGroup: LegendaryGroup?

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a creature's traits and actions.
    ///
    /// - Parameters:
    ///   - creature: Creature to display.
    ///   - legendaryGroup: Legendary group that the creature refers to with ``FifthEdition/Creature/legendaryGroup``,
    ///     or `nil` to display none.
    ///   - edition: Edition whose format to display the creature in, or `nil` for the edition inferred from the
    ///     creature.
    public init(creature: Creature, legendaryGroup: LegendaryGroup? = nil, edition: Edition? = nil) {
        self.creature = creature
        self.legendaryGroup = legendaryGroup
        self.edition = edition
    }

    public var body: some View {
        switch edition ?? creature.inferredEdition {
        case .legacy: LegacyCreatureEntries(creature: creature, legendaryGroup: legendaryGroup)
        case .modern: ModernCreatureEntries(creature: creature, legendaryGroup: legendaryGroup)
        }
    }
}

#Preview("Inferred (Modern)") {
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
            CreatureStats(creature: creature)
            CreatureEntries(creature: creature)
        }
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}

#Preview("Inferred (Legacy)") {
    let creature = Creature(
        name: "Adult Red Dragon",
        source: "MM",
        reprintedAs: ["Adult Red Dragon|XMM"],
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
            CreatureStats(creature: creature)
            CreatureEntries(creature: creature)
        }
    }
    .textSelection(.enabled)
    .tint(.legacyStatBlock)
    .padding()
}

#Preview("Modern (Forced)") {
    let creature = Creature(
        name: "Adult Red Dragon",
        source: "MM",
        reprintedAs: ["Adult Red Dragon|XMM"],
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
            CreatureStats(creature: creature, edition: .modern)
            CreatureEntries(creature: creature, edition: .modern)
        }
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}

#Preview("Legacy (Forced)") {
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
            CreatureStats(creature: creature, edition: .legacy)
            CreatureEntries(creature: creature, edition: .legacy)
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
            CreatureStats(creature: creature)
            CreatureEntries(creature: creature)
        }
    }
    .textSelection(.enabled)
    .tint(.legacyStatBlock)
    .padding()
}

#Preview("With Legendary Group") {
    let creature = Creature(
        name: "Adult Red Dragon",
        source: "MM",
        reprintedAs: ["Adult Red Dragon|XMM"],
        size: [.huge],
        type: [.dragon],
        alignment: [.chaoticEvil],
        action: [.init("Multiattack", entries: ["The dragon makes three attacks."])],
        legendaryGroup: "Red Dragon|MM",
    )
    let legendaryGroup = LegendaryGroup(
        "Red Dragon",
        source: "MM",
        lairActions: [
            "On initiative count 20 (losing initiative ties), the dragon takes a lair action:",
            .list(.init(items: [
                "Magma erupts from a point on the ground the dragon can see within 120 feet of it.",
                "A tremor shakes the lair in a 60-foot radius around the dragon.",
            ])),
        ],
        regionalEffects: [
            .list(.init(items: ["Small earthquakes are common within 6 miles of the dragon's lair."])),
            "If the dragon dies, these effects fade over the course of {@dice 1d10} days.",
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            CreatureStats(creature: creature)
            CreatureEntries(creature: creature, legendaryGroup: legendaryGroup)
        }
    }
    .textSelection(.enabled)
    .tint(.legacyStatBlock)
    .padding()
}
