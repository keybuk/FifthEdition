//
//  Entry+RefClassFeature+PrintedEntry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

public extension Entry.RefClassFeature {
    /// Returns the class feature that the entry refers to, as the books print it in place of the reference.
    ///
    /// The level of the feature is left out, since the entries around the reference usually give it.
    ///
    /// - Parameter feature: Feature that the entry refers to.
    /// - Returns: Entry to display.
    func printedEntry(for feature: ClassFeature) -> Entry {
        feature.printedEntry(named: feature.name, entries: feature.entries)
    }
}
