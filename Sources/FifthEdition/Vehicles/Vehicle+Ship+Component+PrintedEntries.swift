//
//  Vehicle+Ship+Component+PrintedEntries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Vehicle.Ship.Component {
    /// Returns the text of the component as it is read.
    ///
    /// How the component moves the ship comes first, in a list with an item for each way that it can.
    ///
    /// ```swift
    /// let sails = Vehicle.Ship.Component(name: "Sails", speeds: [.init(mode: "water", entries: ["45 ft."])], ...)
    /// sails.printedEntries()
    /// // "Speed (water). 45 ft."
    /// ```
    ///
    /// - Parameter locale: Locale to use for the names of the items.
    /// - Returns: Entries to display.
    func printedEntries(locale: Locale = .autoupdatingCurrent) -> [Entry] {
        let items: [Entry] = locomotion.map { mode in
            .item(.init(
                name: String(localized: "Locomotion (\(mode.mode))", bundle: .module, locale: locale),
                entries: mode.entries,
            ))
        } + speeds.map { mode in
            .item(.init(
                name: String(localized: "Speed (\(mode.mode))", bundle: .module, locale: locale),
                entries: mode.entries,
            ))
        }
        return (items.isEmpty ? [] : [.list(.init(items: items, style: .hangNoTitle))]) + entries
    }
}
