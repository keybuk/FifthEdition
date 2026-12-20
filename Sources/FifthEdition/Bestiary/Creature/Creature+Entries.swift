//
//  Creature+Entries.swift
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
        let keyed = actions.map { action in
            (key: action.name.lowercased(), entry: Entry.entries(.init(name: action.name, entries: action.entries)))
        }

        // Spellcasting is not placed before the attacks that come before the last one.
        let lastAttack = actions.lastIndex { action in
            if case let .string(string)? = action.entries.first {
                string.contains("{@atk ") || string.contains("{@atkr ")
            } else {
                false
            }
        } ?? 0

        return spellcasting
            .filter { $0.section == section }
            .reduce(into: keyed) { result, spellcasting in
                // Spellcasting described by its header is an item like the legendary actions around it.
                let isDescribed = !spellcasting.headerEntries.isEmpty && spellcasting.hidden.contains(.legendary)
                let entry: Entry = if section == .legendary, isDescribed {
                    .item(.init(name: spellcasting.name, entries: spellcasting.headerEntries))
                } else {
                    .spellcasting(spellcasting)
                }

                let key = spellcasting.name.lowercased()
                let index = result[lastAttack...].firstIndex { $0.key >= key } ?? result.endIndex
                result.insert((key: key, entry: entry), at: index)
            }
            .map(\.entry)
    }

    /// Traits of the creature in the order of a stat block, with the spellcasting displayed as a trait among them.
    ///
    /// Traits with a sort order come first, then those placed before the rest, then the others in the order of their
    /// names, with traits that only apply to one form of the creature last. Traits that are placed alike stay in the
    /// order of ``trait``, with the spellcasting after them.
    ///
    /// A trait is a block of entries with its name, and spellcasting is an ``Entry/spellcasting(_:)`` entry.
    var sortedTraits: [Entry] {
        // TODO: display inset traits as insets.
        let keyed = trait
            .map { trait in
                (key: Self.traitSortKey(name: trait.name, sort: trait.sort),
                 entry: Entry.entries(.init(name: trait.name, entries: trait.entries)))
            }
            .enumerated()
            .sorted { lhs, rhs in
                // Traits that are placed alike stay in their order.
                if lhs.element.key != rhs.element.key {
                    lhs.element.key < rhs.element.key
                } else {
                    lhs.offset < rhs.offset
                }
            }
            .map(\.element)

        return spellcasting
            .filter { $0.section == .trait }
            .reduce(into: keyed) { result, spellcasting in
                // Spellcasting follows the traits that are placed alike.
                let key = Self.traitSortKey(name: spellcasting.name, sort: nil)
                let index = result.firstIndex { $0.key > key } ?? result.endIndex
                result.insert((key: key, entry: .spellcasting(spellcasting)), at: index)
            }
            .map(\.entry)
    }

    /// Names of the traits that are placed before the rest, in their order.
    private static let firstTraits = ["temporary statblock", "special equipment", "shapechanger"]

    /// Returns the key that a trait is ordered by.
    /// - Parameters:
    ///   - name: Name of the trait.
    ///   - sort: Sort order of the trait.
    /// - Returns: Values to compare in turn, which place the trait as the ``sortedTraits`` are ordered.
    private static func traitSortKey(name: String, sort: Int?) -> (group: Int, order: Int, name: String) {
        let name = name.lowercased().trimmingCharacters(in: .whitespaces)

        if let sort {
            return (group: 0, order: sort, name: "")
        }
        if name.hasSuffix(" only)") {
            return (group: 3, order: 0, name: name)
        }
        if let index = firstTraits.firstIndex(of: name) {
            return (group: 1, order: index, name: "")
        }

        return (group: 2, order: 0, name: name)
    }
}
