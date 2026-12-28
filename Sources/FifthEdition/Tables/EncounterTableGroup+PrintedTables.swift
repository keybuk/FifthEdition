//
//  EncounterTableGroup+PrintedTables.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

public extension EncounterTableGroup {
    /// Returns the tables of the group as they are read.
    ///
    /// The caption of each table is made from the name of the group and the levels that the encounters are for, unless
    /// the table has a caption of its own. The first column has the dice that are rolled, and the last has the attitude
    /// of the creatures when it is rolled for too.
    ///
    /// ```swift
    /// let group = EncounterTableGroup(
    ///     name: "Arctic",
    ///     tables: [EncounterTable(levels: 1...4, ...)],
    ///     ...
    /// )
    /// group.printedTables().first?.caption
    /// // "Arctic Encounters (Levels 1–4)"
    /// ```
    ///
    /// - Parameter locale: Locale of the captions and labels.
    /// - Returns: Tables to display.
    func printedTables(locale: Locale = .autoupdatingCurrent) -> [Entry.Table] {
        let encounter = String(localized: "Encounter", bundle: .module, locale: locale)
        let attitude = String(localized: "Attitude", bundle: .module, locale: locale)
        return tables.map { table in
            Entry.Table(
                page: table.page,
                caption: caption(of: table, locale: locale),
                colLabels: [.init(rolling: table.dice), .string(encounter)]
                    + (table.hasAttitudes ? [.string(attitude)] : []),
                colStyles: table.hasAttitudes
                    ? ["col-2 text-center", "col-8", "col-2 text-center"]
                    : ["col-2 text-center", "col-10"],
                rows: table.rows.map { row in
                    .cells(
                        [.tableCell(.init(roll: .init(matching: row.rolls, of: table.dice))), row.encounter]
                            + (table.hasAttitudes ? [row.attitude ?? "—"] : []),
                    )
                },
                footnotes: table.footnotes,
            )
        }
    }

    /// Returns the caption of a table.
    /// - Parameters:
    ///   - table: Table of the group.
    ///   - locale: Locale of the caption.
    /// - Returns: Caption, with the levels that the encounters are for.
    private func caption(of table: EncounterTable, locale: Locale) -> String {
        var caption: String
        if let tableCaption = table.caption {
            caption = tableCaption
        } else {
            caption = name
            if let prefix = table.captionPrefix {
                caption = String(localized: "\(prefix) \(caption)", bundle: .module, locale: locale)
            }
            if let suffix = table.captionSuffix {
                caption = String(localized: "\(caption) \(suffix)", bundle: .module, locale: locale)
            }

            // The name of the group often says that they are encounters.
            if !name.contains(/\bencounters?\b/.ignoresCase()) {
                caption = String(localized: "\(caption) Encounters", bundle: .module, locale: locale)
            }
        }

        guard let levels = table.levels else { return caption }
        let lowest = levels.lowerBound.formatted(.number.locale(locale))
        let highest = levels.upperBound.formatted(.number.locale(locale))
        return if levels.count == 1 {
            String(localized: "\(caption) (Level \(lowest))", bundle: .module, locale: locale)
        } else {
            String(localized: "\(caption) (Levels \(lowest)–\(highest))", bundle: .module, locale: locale)
        }
    }
}
