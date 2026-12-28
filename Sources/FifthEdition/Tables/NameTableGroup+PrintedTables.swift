//
//  NameTableGroup+PrintedTables.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

public extension NameTableGroup {
    /// Returns the tables of the group as they are read.
    ///
    /// The caption of each table says whose names it has. The first column has the dice that are rolled.
    ///
    /// ```swift
    /// let group = NameTableGroup(
    ///     name: "Dragonborn",
    ///     tables: [NameTable(option: "Female", ...)],
    ///     ...
    /// )
    /// group.printedTables().first?.caption
    /// // "Dragonborn Names – Female"
    /// ```
    ///
    /// - Parameter locale: Locale of the captions and labels.
    /// - Returns: Tables to display.
    func printedTables(locale: Locale = .autoupdatingCurrent) -> [Entry.Table] {
        tables.map { table in
            Entry.Table(
                page: table.page,
                caption: String(localized: "\(name) Names – \(table.option)", bundle: .module, locale: locale),
                colLabels: [
                    .init(rolling: table.dice),
                    .string(String(localized: "Name", bundle: .module, locale: locale)),
                ],
                colStyles: ["col-2 text-center", "col-10"],
                rows: table.rows.map { row in
                    .cells([.tableCell(.init(roll: .init(matching: row.rolls, of: table.dice))), .string(row.name)])
                },
            )
        }
    }
}
