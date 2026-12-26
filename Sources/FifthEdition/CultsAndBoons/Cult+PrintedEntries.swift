//
//  Cult+PrintedEntries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Foundation

public extension Cult {
    /// Returns the text of the cult as it is read.
    ///
    /// The goals of the cult, its typical members and their spells are listed before its description. A cult with none
    /// of them has only its description.
    ///
    /// ```swift
    /// let cult = Cult(name: "Cult of Levistus", goal: "Survival", entries: ["Levistus is trapped in ice."], ...)
    /// cult.printedEntries()
    /// // "Goals: Survival"
    /// // "Levistus is trapped in ice."
    /// ```
    ///
    /// - Parameter locale: Locale of the labels.
    /// - Returns: Entries to display.
    func printedEntries(locale: Locale = .autoupdatingCurrent) -> [Entry] {
        let details: [(label: String, entry: Entry?)] = [
            (String(localized: "Goals:", bundle: .module, locale: locale), goal),
            (String(localized: "Typical Cultists:", bundle: .module, locale: locale), cultists),
            (String(localized: "Signature Spells:", bundle: .module, locale: locale), signatureSpells),
        ]
        let items: [Entry] = details
            .filter { $0.entry != nil }
            .map { .item(.init(name: $0.label, entry: $0.entry)) }
        return if items.isEmpty { entries } else { [.list(.init(items: items, style: .hangNoTitle))] + entries }
    }
}
