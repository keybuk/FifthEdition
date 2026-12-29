//
//  CharacterClass+PrintedTable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

public extension CharacterClass {
    /// Returns the table of the class as the books print it, with a row for each level.
    ///
    /// Every class has columns for the level, the proficiency bonus, and the names of the features gained, which refer
    /// to the features. The ``tableGroups`` of the class follow, and then those of the subclass.
    ///
    /// ```swift
    /// let barbarian = CharacterClass(
    ///     name: "Barbarian",
    ///     source: "XPHB",
    ///     ...,
    ///     features: ["Rage|Barbarian|XPHB|1", ...],
    ///     tableGroups: [ClassTableGroup(columns: ["Rages", ...], rows: ...)],
    /// )
    /// barbarian.printedTable()
    /// // "Level | Proficiency Bonus | Class Features | Rages | ..."
    /// // "1     | +2                | Rage, ...      | 2     | ..."
    /// ```
    ///
    /// - Parameters:
    ///   - features: Features of the class, which are only used to leave out of the table those that are printed in a
    ///     box of their own.
    ///   - subclass: Subclass whose columns to add, or `nil` for those of the class alone.
    ///   - edition: Edition of the books to print the table as, or `nil` for that of the class.
    ///   - locale: Locale to use for the text that isn't part of the class.
    /// - Returns: Table to display.
    func printedTable(
        using features: [ClassFeature] = [],
        subclass: Subclass? = nil,
        edition: Edition? = nil,
        locale: Locale = .autoupdatingCurrent,
    ) -> Entry.Table {
        let edition = edition ?? self.edition
        let groups = tableGroups + (subclass?.tableGroups ?? [])
        let (caption, featuresLabel) = switch edition {
        case .modern: (
                String(localized: "\(name) Features", bundle: .module, locale: locale),
                String(localized: "Class Features", bundle: .module, locale: locale),
            )
        case .legacy: (
                String(localized: "The \(name)", bundle: .module, locale: locale),
                String(localized: "Features", bundle: .module, locale: locale),
            )
        }
        let labels: [Entry.Table.Label] = [
            .string(String(localized: "Level", bundle: .module, locale: locale)),
            .string(String(localized: "Proficiency Bonus", bundle: .module, locale: locale)),
            .string(featuresLabel),
        ] + groups.flatMap(\.columns).map { .string($0) }

        // Titles span the columns of their group, beside an empty label for the columns that every class has.
        let titles: [Entry.Table.Label] = if groups.contains(where: { $0.title != nil }) {
            [.header(.init(entry: "", width: 3))]
                + groups.map { .header(.init(entry: $0.title ?? "", width: $0.columns.count)) }
        } else {
            []
        }

        let boxed = Set(features.filter { $0.form == .inset }.map(\.identifier))
        let printed = self.features.filter { !boxed.contains($0.identifier) }
        return Entry.Table(
            caption: caption,
            colLabelRows: [titles, labels].filter { !$0.isEmpty },
            colStyles: ["text-center", "text-center", ""] + groups.flatMap(\.columns).map { _ in "text-center" },
            rows: (1...max(20, groups.map(\.rows.count).max() ?? 0)).map { level in
                let names = printed.filter { $0.identifier.level == level }.map { feature in
                    feature.identifier.tag(text: feature.tableDisplayName)
                }
                return .cells([
                    .string(printedLevel(level, edition: edition, locale: locale)),
                    .string(((level - 1) / 4 + 2).formatted(.number.sign(strategy: .always()).locale(locale))),
                    .string(names.isEmpty ? "—" : names.formatted(.list(type: .and, width: .narrow).locale(locale))),
                ] + groups.flatMap { $0.printedCells(at: level) })
            },
        )
    }
}

private extension CharacterClass {
    /// Returns a level as the books print it in the first column of the table.
    /// - Parameters:
    ///   - level: Level of the row.
    ///   - edition: Edition of the books.
    ///   - locale: Locale to format the level in.
    /// - Returns: Number such as "3" in 2024 books, or "3rd" in 2014 books.
    func printedLevel(_ level: Int, edition: Edition, locale: Locale) -> String {
        let number = level.formatted(.number.locale(locale))
        switch edition {
        case .modern: return number
        case .legacy:
            let formatter = NumberFormatter()
            formatter.numberStyle = .ordinal
            formatter.locale = locale
            return formatter.string(from: level as NSNumber) ?? number
        }
    }
}

private extension ClassTableGroup {
    /// Returns the cells of the group's columns.
    /// - Parameter level: Level of the row.
    /// - Returns: Cell for each column, with a dash in any that has nothing at the level.
    func printedCells(at level: Int) -> [Entry] {
        let cells: [Entry] = switch rows {
        case let .entries(rows): level <= rows.count ? rows[level - 1] : []
        case let .spellSlots(rows): level <= rows.count ? rows[level - 1].map { .integer($0) } : []
        }
        let missing = max(columns.count - cells.count, 0)
        return cells.map { $0 == .integer(0) ? "—" : $0 } + Array(repeating: "—", count: missing)
    }
}

private extension ClassTableGroup.Rows {
    /// Number of rows.
    var count: Int {
        switch self {
        case let .entries(rows): rows.count
        case let .spellSlots(rows): rows.count
        }
    }
}
