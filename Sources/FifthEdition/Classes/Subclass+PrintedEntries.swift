//
//  Subclass+PrintedEntries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

public extension Subclass {
    /// Returns the text of the subclass as the books print it, with its features in order.
    ///
    /// The first feature of most subclasses has the name of the subclass, and introduces it. Its text comes first,
    /// without the name, which is the heading of the whole. A feature that another refers to is printed in its place.
    ///
    /// ```swift
    /// let berserker = Subclass(
    ///     name: "Path of the Berserker",
    ///     ...,
    ///     features: ["Path of the Berserker|Barbarian|XPHB|Berserker|XPHB|3", ...],
    /// )
    /// berserker.printedEntries(using: subclassFeatures)
    /// // "Barbarians who walk the Path of the Berserker direct their Rage primarily toward violence. ..."
    /// // "Level 3: Frenzy. If you use Reckless Attack while your Rage is active, ..."
    /// // ...
    /// ```
    ///
    /// - Parameters:
    ///   - features: Features of the subclass, which may be among those of others. Only the name is printed of any that
    ///     is missing.
    ///   - edition: Edition of the books to print the subclass as, or `nil` for that of the subclass.
    ///   - locale: Locale to use for the text that isn't part of the subclass.
    /// - Returns: Entries to display.
    func printedEntries(
        using features: [SubclassFeature],
        edition: Edition? = nil,
        locale: Locale = .autoupdatingCurrent,
    ) -> [Entry] {
        printedEntries(
            of: self.features,
            using: Dictionary(features.map { ($0.identifier, $0) }) { first, _ in first },
            edition: edition ?? self.edition,
            locale: locale,
        )
    }
}

extension Subclass {
    /// Returns the text of some of the features of the subclass.
    /// - Parameters:
    ///   - identifiers: Identifiers of the features to print.
    ///   - features: Features to find them in.
    ///   - edition: Edition of the books to print the names of the features as.
    ///   - locale: Locale to use for the levels of the features.
    /// - Returns: Entries to display, without the name of the feature that introduces the subclass.
    func printedEntries(
        of identifiers: [SubclassFeature.Identifier],
        using features: [SubclassFeature.Identifier: SubclassFeature],
        edition: Edition,
        locale: Locale,
    ) -> [Entry] {
        identifiers.flatMap { identifier -> [Entry] in
            let feature = features[identifier] ?? SubclassFeature(
                name: identifier.name,
                source: identifier.source,
                subclass: identifier.subclass,
                level: identifier.level,
            )
            let entries = printedEntries(of: feature, using: features, edition: edition, locale: locale)
            return if isIntroduction(feature) {
                entries
            } else {
                [feature.printedEntry(named: feature.printedName(edition: edition, locale: locale), entries: entries)]
            }
        }
    }

    /// Returns whether a feature introduces the subclass, rather than being one that a character gains.
    /// - Parameter feature: Feature to test, which may be that of another subclass.
    func isIntroduction(_ feature: SubclassFeature) -> Bool {
        // Deliberately compares the names without case, since it is not significant. English names not localized.
        feature.name.lowercased() == name.lowercased()
    }

    /// Returns the entries of a feature, with those that it refers to in place of the references.
    /// - Parameters:
    ///   - feature: Feature to print.
    ///   - features: Features to find others in.
    ///   - edition: Edition of the books to print the names of the features as.
    ///   - locale: Locale to use for the levels of the features.
    /// - Returns: Entries to display. References within other entries, such as options, are left for a view to display.
    private func printedEntries(
        of feature: SubclassFeature,
        using features: [SubclassFeature.Identifier: SubclassFeature],
        edition: Edition,
        locale: Locale,
    ) -> [Entry] {
        // A feature isn't printed within itself.
        var features = features
        features[feature.identifier] = nil

        return feature.entries.map { entry in
            guard case let .refSubclassFeature(reference) = entry,
                  let referenced = features[reference.subclassFeature]
            else { return entry }

            return referenced.printedEntry(
                named: referenced.printedName(edition: edition, locale: locale),
                entries: printedEntries(of: referenced, using: features, edition: edition, locale: locale),
            )
        }
    }
}
