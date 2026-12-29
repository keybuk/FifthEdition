//
//  Entry+RefOptionalFeature+PrintedEntry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

public extension Entry.RefOptionalFeature {
    /// Returns the optional feature that the entry refers to, as the books print it in place of the reference.
    ///
    /// The prerequisites and cost of the feature are left out, since the entries around the reference usually give
    /// them, unless the reference preserves them.
    ///
    /// - Parameters:
    ///   - feature: Optional feature that the entry refers to.
    ///   - locale: Locale to format the prerequisites and cost in.
    /// - Returns: Entry to display, with the ``name`` of the reference when it has one.
    func printedEntry(for feature: OptionalFeature, locale: Locale = .autoupdatingCurrent) -> Entry {
        var entries = feature.entries
        if preserve?.consumes == true, let cost = feature.cost {
            let cost = cost.formatted(.resourceCost.locale(locale))
            let text = String(localized: "Cost: \(cost)", bundle: .module, locale: locale)
            entries.insert(.string("{@i \(text)}"), at: 0)
        }
        if preserve?.prerequisite == true, !feature.prerequisites.isEmpty {
            let prerequisites = switch feature.edition {
            case .modern: feature.prerequisites.formatted(.prerequisites().locale(locale))
            case .legacy:
                feature.prerequisites.formatted(
                    .prerequisites(memberStyle: .prerequisite(
                        case: .lowercased,
                        kind: .hidden,
                        level: .ordinal,
                        minimum: .spelledOut,
                        training: .proficiency,
                    )).locale(locale),
                )
            }
            let text = String(localized: "Prerequisite: \(prerequisites)", bundle: .module, locale: locale)
            entries.insert(.string("{@i \(text)}"), at: 0)
        }
        return .entries(.init(name: name ?? feature.name, entries: entries))
    }
}
