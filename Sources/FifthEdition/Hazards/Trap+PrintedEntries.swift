//
//  Trap+PrintedEntries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Trap {
    /// Returns the text of the trap as it is read.
    ///
    /// A trap that is described in sections has its description first, and then a block for each section that it has.
    /// Others have only their description, since what triggers them is printed above it.
    ///
    /// ```swift
    /// let trap = Trap(name: "Net", type: .simple, entries: ["A net falls."], trigger: ["A trip wire."], ...)
    /// trap.printedEntries()
    /// // "A net falls."
    /// // "Trigger. A trip wire."
    /// ```
    ///
    /// - Parameter locale: Locale to use for the headings, and for when the trap acts.
    /// - Returns: Entries to display.
    func printedEntries(locale: Locale = .autoupdatingCurrent) -> [Entry] {
        guard type.isDescribedInSections else { return entries }

        let sections: [(name: String, entries: [Entry])] = [
            (String(localized: "Trigger", bundle: .module, locale: locale), trigger),
            (String(localized: "Effect", bundle: .module, locale: locale), effect),
            (String(localized: "Initiative", bundle: .module, locale: locale), initiativeEntries(locale: locale)),
            (String(localized: "Active Elements", bundle: .module, locale: locale), activeElements),
            (String(localized: "Dynamic Elements", bundle: .module, locale: locale), dynamicElements),
            (String(localized: "Constant Elements", bundle: .module, locale: locale), constantElements),
            (String(localized: "Countermeasures", bundle: .module, locale: locale), countermeasures),
        ]
        return entries + sections
            .filter { !$0.entries.isEmpty }
            .map { .entries(.init(name: $0.name, entries: $0.entries)) }
    }
}

private extension Trap {
    /// Returns when the trap acts.
    /// - Parameter locale: Locale of the text.
    /// - Returns: Entries to display, or an empty array when the trap doesn't act in turns.
    func initiativeEntries(locale: Locale) -> [Entry] {
        guard let initiative else { return [] }

        let turns = switch initiative.turns {
        case .ten: String(localized: "initiative count 10", bundle: .module, locale: locale)
        case .twenty: String(localized: "initiative count 20", bundle: .module, locale: locale)
        case .twentyAndTen: String(
                localized: "initiative count 20 and initiative count 10",
                bundle: .module,
                locale: locale,
            )
        }
        let text = if let note = initiative.note {
            String(localized: "The trap acts on \(turns) (\(note)).", bundle: .module, locale: locale)
        } else {
            String(localized: "The trap acts on \(turns).", bundle: .module, locale: locale)
        }
        return [.string(text)]
    }
}
