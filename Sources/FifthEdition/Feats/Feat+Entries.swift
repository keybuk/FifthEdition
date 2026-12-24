//
//  Feat+Entries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Feat {
    /// Returns the description of the feat as the books print it, with its ability score increases.
    ///
    /// The increases are the first items of the feat's first list, so that they are among its benefits. In a feat
    /// that has no list they come before its first named entry, under a name of their own, or before everything when it
    /// has none of those either. Increases that the description already mentions aren't added.
    ///
    /// ```swift
    /// let feat = Feat(
    ///     name: "Actor",
    ///     source: "PHB",
    ///     abilityScoreIncreases: [AbilityScoreIncrease([.charisma: 1])],
    ///     entries: ["You gain the following benefits:", .list(.init(items: ["You can mimic speech."]))],
    /// )
    /// feat.printedEntries()
    /// // "You gain the following benefits:"
    /// // "• Increase your Charisma score by 1, to a maximum of 20."
    /// // "• You can mimic speech."
    /// ```
    ///
    /// - Parameter locale: Locale to format the increases in.
    /// - Returns: Entries to display.
    func printedEntries(locale: Locale = .autoupdatingCurrent) -> [Entry] {
        let increases = abilityScoreIncreases.filter { !$0.isHidden }.map { increase in
            // Text that takes the place of the usual wording may hold markup, which formatting it would lose.
            increase.choice?.text ?? increase.formatted(.abilityScoreIncrease(width: .wide).locale(locale))
        }
        guard !increases.isEmpty else { return entries }

        let name = String(localized: "Ability Score Increase", bundle: .module, locale: locale)
        var entries = entries
        for index in entries.indices {
            guard case var .list(list) = entries[index] else { continue }

            // The names of items are written with their punctuation.
            let hasNamedItems = list.items.allSatisfy { if case .item = $0 { true } else { false } }
            list.items.insert(
                contentsOf: increases.map { increase in
                    if hasNamedItems {
                        .item(.init(name: "\(name).", entry: .string(increase)))
                    } else {
                        .string(increase)
                    }
                },
                at: 0,
            )
            entries[index] = .list(list)
            return entries
        }

        let firstNamed = entries.firstIndex { if case .entries = $0 { true } else { false } }
        if let firstNamed {
            entries.insert(.entries(.init(name: name, entries: increases.map(Entry.string))), at: firstNamed)
        } else {
            entries.insert(contentsOf: increases.map(Entry.string), at: 0)
        }
        return entries
    }
}
