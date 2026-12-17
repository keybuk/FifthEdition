//
//  CreatureEntries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import FifthEdition
import SwiftUI

/// View displaying a Creature's traits and actions.
///
/// A ``CreatureEntries`` view displays the part of a stat block beneath the creature's statistics, in the format
/// used in the books: its traits, actions, bonus actions, reactions, legendary actions, and mythic actions, each
/// under a heading, and then its footer. Spellcasting is displayed in the section that it names.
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
/// ## Styling
/// The heading of each section, and the names of traits and actions, follow the styling of ``EntryView``: headings
/// use the active ``tint(_:)`` color, and inline markup is displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``.
public struct CreatureEntries: View {
    @Environment(\.locale) private var locale

    public let creature: Creature

    /// Creates a view of a creature's traits and actions.
    ///
    /// - Parameter creature: Creature to display.
    public init(creature: Creature) {
        self.creature = creature
    }

    public var body: some View {
        VStack(alignment: .leading) {
            section("Traits", entries: creature.sortedTraits)
            section("Actions",
                    note: creature.actionNote,
                    header: creature.actionHeader,
                    entries: actions(creature.action, in: .action))
            section("Bonus Actions",
                    note: creature.bonusNote,
                    header: creature.bonusHeader,
                    entries: actions(creature.bonus, in: .bonus))
            section("Reactions",
                    note: creature.reactionNote,
                    header: creature.reactionHeader,
                    entries: actions(creature.reaction, in: .reaction))
            section("Legendary Actions",
                    header: creature.legendaryHeader.isEmpty ? [legendaryIntroduction] : creature.legendaryHeader,
                    entries: hangingActions(creature.legendary, in: .legendary))
            section("Mythic Actions",
                    header: creature.mythicHeader,
                    entries: hangingActions(creature.mythic, in: .mythic))

            if !creature.footer.isEmpty {
                EntryView(creature.footer)
            }
        }
        .entryDepth(.inline)
    }

    /// Returns the view for a section of the stat block.
    /// - Parameters:
    ///   - title: Title of the section.
    ///   - note: Note shown alongside the title.
    ///   - header: Entries displayed before those of the section.
    ///   - entries: Entries of the section, which is not displayed when there are none.
    @ViewBuilder
    private func section(_ title: LocalizedStringKey,
                         note: String? = nil,
                         header: [Entry] = [],
                         entries: [Entry]) -> some View
    {
        if !entries.isEmpty {
            let title = Text(title, bundle: .module)
            let heading = if let note {
                Text("\(title) (\(Text(verbatim: note).font(.footnote)))", bundle: .module)
            } else {
                title
            }

            heading
                .font(.title3.lowercaseSmallCaps())
                .foregroundStyle(.tint)
                .padding(.top, 8)

            Divider()
                .background(.tint)

            EntryView(header + entries)
        }
    }

    /// Returns the entries of a section, with the spellcasting displayed in that section placed among the actions.
    ///
    /// Actions keep their order. Spellcasting is placed after the attacks, among the other actions in the order of
    /// their names.
    ///
    /// - Parameters:
    ///   - actions: Actions of the section.
    ///   - section: Section of the stat block.
    /// - Returns: Entries to display.
    private func actions(_ actions: [Creature.Action], in section: Spellcasting.Section) -> [Entry] {
        let named = actions.map { action in
            (name: action.name, entry: Entry.entries(.init(name: action.name, entries: action.entries)))
        }

        // Spellcasting is not placed before the last of the attacks
        let lastAttack = actions.lastIndex { action in
            if case let .string(string)? = action.entries.first {
                string.contains("{@atk ") || string.contains("{@atkr ")
            } else {
                false
            }
        } ?? 0

        return creature.spellcasting
            .filter { $0.section == section }
            .reduce(into: named) { result, spellcasting in
                let name = spellcasting.name.lowercased()
                let index = result[lastAttack...].firstIndex { $0.name.lowercased() >= name } ?? result.endIndex
                result.insert((name: spellcasting.name, entry: .spellcasting(spellcasting)), at: index)
            }
            .map(\.entry)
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

        // A named creature is referred to as "they", and others as "it"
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

    /// Returns the entries of a section that is displayed as a list, with the spellcasting displayed in that section
    /// after the actions.
    /// - Parameters:
    ///   - actions: Actions of the section.
    ///   - section: Section of the stat block.
    /// - Returns: Entries to display, which is a single list unless there are no actions.
    private func hangingActions(_ actions: [Creature.Action], in section: Spellcasting.Section) -> [Entry] {
        let items = actions.map { Entry.item(.init(name: $0.name, entries: $0.entries)) }
            + creature.spellcasting.filter { $0.section == section }.map { spellcasting -> Entry in
                // Spellcasting described by its header is an item like the actions around it
                let isDescribed = !spellcasting.headerEntries.isEmpty && spellcasting.hidden.contains(.legendary)
                return if section == .legendary, isDescribed {
                    Entry.item(.init(name: spellcasting.name, entries: spellcasting.headerEntries))
                } else {
                    Entry.spellcasting(spellcasting)
                }
            }

        return if items.isEmpty {
            []
        } else {
            [.list(.init(items: items, style: .hangNoTitle))]
        }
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
            CreatureStats(creature: creature)
            CreatureEntries(creature: creature)
        }
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}
