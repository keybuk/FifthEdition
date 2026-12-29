//
//  CharacterClass+Equipment+PrintedEntries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

public extension CharacterClass.Equipment {
    /// Returns the text of the equipment as the books print it.
    ///
    /// Equipment from the 2014 books is a list between two sentences, and that from the 2024 books has its own text.
    ///
    /// ```swift
    /// let equipment = CharacterClass.Equipment(
    ///     isInAdditionToBackground: true,
    ///     items: ["(a) a greataxe or (b) any martial melee weapon", ...],
    ///     goldAlternative: "{@dice 2d4 × 10|2d4 × 10|Starting Gold}",
    /// )
    /// equipment.printedEntries()
    /// // "You start with the following equipment, in addition to the equipment granted by your background:"
    /// // "• (a) a greataxe or (b) any martial melee weapon"
    /// // ...
    /// // "Alternatively, you may start with 2d4 × 10 gp to buy your own equipment."
    /// ```
    ///
    /// - Parameter locale: Locale to use for the sentences.
    /// - Returns: Entries to display.
    func printedEntries(locale: Locale = .autoupdatingCurrent) -> [Entry] {
        guard !items.isEmpty else { return entries }

        let introduction = if isInAdditionToBackground {
            String(
                localized: "You start with the following equipment, in addition to the equipment granted by your background:",
                bundle: .module,
                locale: locale,
            )
        } else {
            String(localized: "You start with the following equipment:", bundle: .module, locale: locale)
        }
        var printed: [Entry] = [.string(introduction), .list(.init(items: items.map(Entry.string)))]
        if let goldAlternative {
            printed.append(.string(String(
                localized: "Alternatively, you may start with \(goldAlternative) gp to buy your own equipment.",
                bundle: .module,
                locale: locale,
            )))
        }
        return printed + entries
    }
}
