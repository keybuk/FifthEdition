//
//  Item+Entries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Item {
    /// Returns the item with the text that it shares with others in place of the names of that text.
    ///
    /// ```swift
    /// let ring = Item(
    ///     name: "Ring of Cold Resistance",
    ///     damageResistances: [.damage(.cold)],
    ///     entries: ["{#itemEntry Ring of Resistance|DMG}"],
    ///     hasReferences: true,
    ///     ...
    /// )
    /// let resolved = ring.resolvingEntries(using: baseItems.entries)
    /// // resolved.entries is ["You have resistance to cold damage while wearing this ring..."]
    /// ```
    ///
    /// The text of an item that names text which isn't in `itemEntries` is left as it is.
    ///
    /// - Parameter itemEntries: Text that items share, such as ``BaseItems/entries``.
    /// - Returns: The item with all of its text.
    func resolvingEntries(using itemEntries: [ItemEntry]) -> Self {
        guard hasReferences else { return self }

        var item = self
        item.entries = entries.flatMap { entry in
            // {#itemEntry Ring of Resistance|DMG}
            guard case let .string(string) = entry,
                  let match = string.wholeMatch(of: /\{#itemEntry (?<name>[^|}]+)(?:\|(?<source>[^}]+))?\}/),
                  let itemEntry = itemEntries.first(where: { itemEntry in
                      itemEntry.uid == UID(String(match.name), source: match.source.map(String.init) ?? "DMG")
                  })
            else { return [entry] }

            return itemEntry.entries.map(filling)
        }
        item.hasReferences = item.entries == entries
        return item
    }
}

private extension Item {
    /// Returns shared text with the properties of the item filled in.
    /// - Parameter entry: Text to fill in.
    /// - Returns: The filled-in text.
    func filling(_ entry: Entry) -> Entry {
        // The text is English in any locale, so what is filled in must be as well.
        let resistances = damageResistances.sorted()
            .formatted(
                .list(memberStyle: .susceptible(case: .lowercased), type: .and).locale(Locale(identifier: "en_US")),
            )

        return entry
            // {{item.resist}}, {{getFullImmRes item.resist}}
            .replacing("{{item.resist}}", with: resistances)
            .replacing("{{getFullImmRes item.resist}}", with: resistances)
            // {{item.detail1}}, {{item.detail2}}
            .replacing("{{item.detail1}}", with: primaryDetail ?? "")
            .replacing("{{item.detail2}}", with: secondaryDetail ?? "")
    }
}
