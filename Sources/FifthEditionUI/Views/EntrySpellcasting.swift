//
//  EntrySpellcasting.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import FifthEdition
import SwiftUI

/// View displaying a spellcasting entry.
///
/// The entry is displayed as a block with the name of the spellcasting as its heading. The spells follow the header
/// entries as a list, with a line for each way they can be cast, in the order a stat block shows them. Hidden lists
/// and hidden spells are left out.
struct EntrySpellcasting: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Spellcasting to display.
    private let spellcasting: Spellcasting

    /// Creates a view displaying a spellcasting entry.
    /// - Parameter spellcasting: Spellcasting to display.
    init(_ spellcasting: Spellcasting) {
        self.spellcasting = spellcasting
    }

    var body: some View {
        EntryBlock(.init(name: spellcasting.name, entries: entries))
    }

    /// Entries of the block, with the spells as a list between the header and footer entries.
    private var entries: [Entry] {
        let spellItems = spellcasting.spells.keys.sorted()
            .filter { !spellcasting.hidden.contains($0) }
            .flatMap { items(in: $0) }
        let spells: [Entry] = if spellItems.isEmpty {
            []
        } else {
            [.list(.init(items: spellItems, style: .hangNoTitle))]
        }
        let footer: [Entry] = if spellcasting.footerEntries.isEmpty {
            []
        } else {
            [.entries(.init(entries: spellcasting.footerEntries))]
        }

        return spellcasting.headerEntries + spells + footer
    }

    /// Returns the items for the spells in a list, one for each way they can be cast.
    /// - Parameter list: List of spells within the spellcasting.
    /// - Returns: Spell items, each named for how often its spells can be cast.
    private func items(in list: Spellcasting.List) -> [Entry] {
        (spellcasting.spells[list] ?? [:])
            .sorted { $0.key < $1.key }
            .compactMap { casting, spells -> Entry? in
                let separator = String(localized: ", ", bundle: .module, locale: locale)
                let text = spells.filter { !$0.isHidden }.map(\.entry).joined(separator: separator)

                // Only spell slots are shown without any spells.
                if text.isEmpty, list != .spells {
                    return nil
                }

                let heading = casting.formatted(.casting(in: list).locale(locale))
                return .itemSpell(.init(name: String(localized: "\(heading):", bundle: .module, locale: locale),
                                        entry: .string(text.isEmpty ? "\u{2014}" : text)))
            }
    }
}

#Preview {
    ScrollView {
        EntryView(
            .spellcasting(Spellcasting(
                "Spellcasting",
                headerEntries: [
                    .string("The mage casts one of the following spells, using Intelligence as the spellcasting "
                        + "ability (spell save {@dc 14}):"),
                ],
                spells: [
                    .will: [.always: ["{@spell detect magic|XPHB}", "{@spell light|XPHB}", "{@spell mage hand|XPHB}"]],
                    .daily: [
                        .uses(2, each: true): ["{@spell fireball|XPHB}", "{@spell invisibility|XPHB}"],
                        .uses(1): ["{@spell cone of cold|XPHB}"],
                    ],
                    .spells: [
                        .slots(level: 0...0, slots: 0): ["{@spell fire bolt|XPHB}"],
                        .slots(level: 1...1, slots: 4): ["{@spell mage armor|XPHB}", "{@spell magic missile|XPHB}"],
                        .slots(level: 2...2, slots: 3): [],
                    ],
                ],
                footerEntries: ["The mage casts {@spell mage armor|XPHB} on itself before combat."],
            )),
        )
        .entryDepth(.inline)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}
