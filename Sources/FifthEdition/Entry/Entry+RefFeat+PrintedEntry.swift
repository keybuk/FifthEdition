//
//  Entry+RefFeat+PrintedEntry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

public extension Entry.RefFeat {
    /// Returns the feat that the entry refers to, as the books print it in place of the reference.
    ///
    /// - Parameters:
    ///   - feat: Feat that the entry refers to.
    ///   - locale: Locale to format the ability score increases of the feat in.
    /// - Returns: Entry to display, with the ``name`` of the reference when it has one.
    func printedEntry(for feat: Feat, locale: Locale = .autoupdatingCurrent) -> Entry {
        .entries(.init(name: name ?? feat.name, entries: feat.printedEntries(locale: locale)))
    }
}
