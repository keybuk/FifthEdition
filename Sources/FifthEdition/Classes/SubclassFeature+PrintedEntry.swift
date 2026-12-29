//
//  SubclassFeature+PrintedEntry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

public extension SubclassFeature {
    /// Returns the name of the feature as the books print it.
    ///
    /// ```swift
    /// let feature = SubclassFeature(name: "Frenzy", ..., level: 3, ...)
    /// feature.printedName(edition: .modern)
    /// // "Level 3: Frenzy"
    ///
    /// feature.printedName(edition: .legacy)
    /// // "Frenzy"
    /// ```
    ///
    /// - Parameters:
    ///   - edition: Edition of the books to print the name as, usually that of the subclass.
    ///   - locale: Locale to use for the level.
    /// - Returns: Name, which follows the level of the feature in 2024 books.
    func printedName(edition: Edition, locale: Locale = .autoupdatingCurrent) -> String {
        switch edition {
        case .modern:
            let level = level.formatted(.number.locale(locale))
            return String(localized: "Level \(level): \(name)", bundle: .module, locale: locale)
        case .legacy:
            return name
        }
    }

    /// Returns the feature as the books print it, with its name as a heading.
    ///
    /// - Parameters:
    ///   - edition: Edition of the books to print the feature as, usually that of the subclass.
    ///   - locale: Locale to use for the level.
    /// - Returns: Entry to display, which depends on the ``form`` of the feature.
    func printedEntry(edition: Edition, locale: Locale = .autoupdatingCurrent) -> Entry {
        printedEntry(named: printedName(edition: edition, locale: locale), entries: entries)
    }
}

extension SubclassFeature {
    /// Returns the feature under another name, or with other entries.
    ///
    /// - Parameters:
    ///   - name: Name to print.
    ///   - entries: Entries to print.
    /// - Returns: Entry to display, which depends on the ``form`` of the feature.
    func printedEntry(named name: String, entries: [Entry]) -> Entry {
        switch form {
        case nil: .entries(.init(name: name, entries: entries))
        case .inset: .inset(.init(name: name, entries: entries))
        case .item: .item(.init(name: name, entries: entries))
        }
    }
}
