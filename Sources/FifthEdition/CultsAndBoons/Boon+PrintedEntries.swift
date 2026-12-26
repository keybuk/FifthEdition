//
//  Boon+PrintedEntries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Foundation

public extension Boon {
    /// Returns the text of the boon as it is read.
    ///
    /// The changes to ability scores and the spells that the boon gives are listed before its description. A boon with
    /// neither has only its description.
    ///
    /// ```swift
    /// let boon = Boon(
    ///     name: "Demonic Boon of Orcus",
    ///     signatureSpells: "{@spell False life} (1st level)",
    ///     entries: ["Orcus grants undeath."],
    ///     ...
    /// )
    /// boon.printedEntries()
    /// // "Signature Spells: False life (1st level)"
    /// // "Orcus grants undeath."
    /// ```
    ///
    /// - Parameter locale: Locale of the labels.
    /// - Returns: Entries to display.
    func printedEntries(locale: Locale = .autoupdatingCurrent) -> [Entry] {
        let details: [(label: String, entry: Entry?)] = [
            (String(localized: "Ability Score Adjustment:", bundle: .module, locale: locale), abilityScoreAdjustment),
            (String(localized: "Signature Spells:", bundle: .module, locale: locale), signatureSpells),
        ]
        let items: [Entry] = details
            .filter { $0.entry != nil }
            .map { .item(.init(name: $0.label, entry: $0.entry)) }
        return if items.isEmpty { entries } else { [.list(.init(items: items, style: .hangNoTitle))] + entries }
    }
}
