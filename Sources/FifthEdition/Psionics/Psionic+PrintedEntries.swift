//
//  Psionic+PrintedEntries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Foundation

public extension Psionic {
    /// Returns the text of the psionic as it is read.
    ///
    /// The description of a discipline is followed by the benefit of focusing on it, and then by each of its modes with
    /// the psi points that it costs and how long it lasts. A talent has only its description.
    ///
    /// ```swift
    /// let psionic = Psionic(
    ///     name: "Adaptive Body",
    ///     source: "UATheMysticClass",
    ///     type: .discipline,
    ///     entries: ["You can alter your body."],
    ///     focus: "You don't need to breathe.",
    ///     modes: [.init(name: "Energy Immunity", cost: 7...7, entries: ["You grant immunity to fire."])],
    /// )
    /// psionic.printedEntries()
    /// // "You can alter your body."
    /// // "Psychic Focus. You don't need to breathe."
    /// // "Energy Immunity (7 psi). You grant immunity to fire."
    /// ```
    ///
    /// - Parameter locale: Locale of the headings.
    /// - Returns: Entries to display.
    func printedEntries(locale: Locale = .autoupdatingCurrent) -> [Entry] {
        var printedEntries = entries
        if let focus {
            let heading = String(localized: "Psychic Focus", bundle: .module, locale: locale)
            printedEntries.append(.entries(.init(name: heading, entries: [.string(focus)])))
        }
        return printedEntries + modes.map { .entries($0.printedBlock(locale: locale)) }
    }
}

private extension Psionic.Mode {
    /// Returns the mode as a block of entries, which ends with a list of its submodes.
    /// - Parameter locale: Locale of the heading.
    /// - Returns: Block of entries to display.
    func printedBlock(locale: Locale) -> Entry.Entries {
        let items: [Entry] = submodes.map {
            .item(.init(name: $0.heading(locale: locale), entries: $0.entries))
        }
        let list: [Entry] = if items.isEmpty { [] } else { [.list(.init(items: items, style: .hangNoTitle))] }
        return Entry.Entries(name: heading(locale: locale), entries: entries + list)
    }

    /// Returns the name of the mode, followed by what it costs and how long it lasts.
    /// - Parameter locale: Locale of the heading.
    /// - Returns: Heading, which may contain inline markup.
    func heading(locale: Locale) -> String {
        let cost = cost?.formatted(.psiCost.locale(locale))
        let concentration = concentration?.formatted(.psionicConcentration.locale(locale))

        return switch (cost, concentration) {
        case let (cost?, concentration?):
            String(localized: "\(name) (\(cost); \(concentration))", bundle: .module, locale: locale)
        case let (detail?, nil), let (nil, detail?):
            String(localized: "\(name) (\(detail))", bundle: .module, locale: locale)
        case (nil, nil):
            name
        }
    }
}
