//
//  Creature+Actions.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

public extension Creature {
    /// Actions of the creature in the order of a stat block, with the spellcasting displayed as an action among
    /// them.
    ///
    /// Actions stay in the order of ``action``. Spellcasting is placed in the order of its name among the actions
    /// from the last attack onwards, so that it follows the attacks before that one.
    ///
    /// An action is a block of entries with its name, and spellcasting is an ``Entry/spellcasting(_:)`` entry.
    var sortedActions: [Entry] {
        sortedEntries(for: action, in: .action)
    }

    /// Bonus actions of the creature in the order of a stat block, with the spellcasting displayed as a bonus action
    /// among them.
    ///
    /// The order and the entries are as for ``sortedActions``.
    var sortedBonusActions: [Entry] {
        sortedEntries(for: bonus, in: .bonus)
    }

    /// Legendary actions of the creature in the order of a stat block, with the spellcasting displayed as a
    /// legendary action among them.
    ///
    /// The order and the entries are as for ``sortedActions``, except that spellcasting described by its header,
    /// with its list of legendary spells hidden, is an ``Entry/item(_:)`` entry of that header.
    var sortedLegendaryActions: [Entry] {
        sortedEntries(for: legendary, in: .legendary)
    }

    /// Mythic actions of the creature in the order of a stat block, with the spellcasting displayed as a mythic
    /// action among them.
    ///
    /// The order and the entries are as for ``sortedActions``.
    var sortedMythicActions: [Entry] {
        sortedEntries(for: mythic, in: .mythic)
    }

    /// Reactions of the creature in the order of a stat block, with the spellcasting displayed as a reaction among
    /// them.
    ///
    /// The order and the entries are as for ``sortedActions``.
    var sortedReactions: [Entry] {
        sortedEntries(for: reaction, in: .reaction)
    }

    /// Returns the actions of a section in the order of a stat block, with the spellcasting displayed in that
    /// section among them.
    /// - Parameters:
    ///   - actions: Actions of the section.
    ///   - section: Section of the stat block.
    /// - Returns: Entries of the section.
    private func sortedEntries(for actions: [Action], in section: Spellcasting.Section) -> [Entry] {
        let named = actions.map { action in
            (name: action.name, entry: Entry.entries(.init(name: action.name, entries: action.entries)))
        }

        // Spellcasting is not placed before the attacks that come before the last one
        let lastAttack = actions.lastIndex { action in
            if case let .string(string)? = action.entries.first {
                string.contains("{@atk ") || string.contains("{@atkr ")
            } else {
                false
            }
        } ?? 0

        return spellcasting
            .filter { $0.section == section }
            .reduce(into: named) { result, spellcasting in
                // Spellcasting described by its header is an item like the legendary actions around it
                let isDescribed = !spellcasting.headerEntries.isEmpty && spellcasting.hidden.contains(.legendary)
                let entry: Entry = if section == .legendary, isDescribed {
                    .item(.init(name: spellcasting.name, entries: spellcasting.headerEntries))
                } else {
                    .spellcasting(spellcasting)
                }

                let name = spellcasting.name.lowercased()
                let index = result[lastAttack...].firstIndex { $0.name.lowercased() >= name } ?? result.endIndex
                result.insert((name: spellcasting.name, entry: entry), at: index)
            }
            .map(\.entry)
    }
}
