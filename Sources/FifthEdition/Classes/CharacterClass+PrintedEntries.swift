//
//  CharacterClass+PrintedEntries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

public extension CharacterClass {
    /// Returns the text of the class as the books print it, with its features in order.
    ///
    /// The features of a subclass follow the feature of the class that gives them. Those of its first level are under
    /// the name of the subclass, and the rest are at the same depth as them.
    ///
    /// ```swift
    /// let barbarian = CharacterClass(name: "Barbarian", ..., features: ["Rage|Barbarian|XPHB|1", ...], ...)
    /// barbarian.printedEntries(using: classFeatures)
    /// // "Level 1: Rage. You can imbue yourself with a primal power called Rage, ..."
    /// // ...
    /// ```
    ///
    /// - Parameters:
    ///   - features: Features of the class, which may be among those of others. Only the name is printed of any that is
    ///     missing.
    ///   - subclass: Subclass to print the features of, or `nil` for the class alone.
    ///   - subclassFeatures: Features of the subclass, which may be among those of others.
    ///   - edition: Edition of the books to print the class as, or `nil` for that of the class.
    ///   - locale: Locale to use for the text that isn't part of the class.
    /// - Returns: Entries to display.
    func printedEntries(
        using features: [ClassFeature],
        subclass: Subclass? = nil,
        subclassFeatures: [SubclassFeature] = [],
        edition: Edition? = nil,
        locale: Locale = .autoupdatingCurrent,
    ) -> [Entry] {
        let edition = edition ?? self.edition
        let features = Dictionary(features.map { ($0.identifier, $0) }) { first, _ in first }
        let subclassFeatures = Dictionary(subclassFeatures.map { ($0.identifier, $0) }) { first, _ in first }

        // A subclass from the other edition may gain its features at other levels than its text says.
        let subclassEdition = subclass?.edition == self.edition ? edition : .legacy

        var remaining = subclass?.features ?? []
        return self.features.indices.flatMap { index -> [Entry] in
            let identifier = self.features[index].identifier
            let feature = features[identifier] ?? ClassFeature(
                name: identifier.name,
                source: identifier.source,
                characterClass: identifier.characterClass,
                level: identifier.level,
            )
            let entry = feature.printedEntry(edition: edition, locale: locale)

            // The last feature of a level is followed by any features of the subclass that no other gives, which are
            // those of every level before that of the next.
            let nextLevel = index + 1 < self.features.count ? self.features[index + 1].identifier.level : .max
            let level: Int? = if nextLevel > identifier.level {
                nextLevel - 1
            } else if self.features[index].subclassGain != nil {
                identifier.level
            } else {
                nil
            }
            guard let subclass, let level else { return [entry] }

            let gained = remaining.filter { $0.level <= level }
            guard !gained.isEmpty else { return [entry] }
            remaining.removeAll { $0.level <= level }

            let introducesSubclass = gained.first == subclass.features.first
            return [entry, .entries(.init(
                name: introducesSubclass ? subclass.name : nil,
                entries: subclass.printedEntries(
                    of: gained,
                    using: subclassFeatures,
                    edition: subclassEdition,
                    locale: locale,
                ),
            ))]
        }
    }
}
