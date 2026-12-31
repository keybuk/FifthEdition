//
//  Deity+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation

extension Deity: CopyableContent {
    /// Property that a copy of a deity takes from its parent only when ``Copy/preserve`` holds it.
    public typealias PreservableProperty = PrintingProperty
}

extension Deity: CopyDecodable {
    /// Decodes only the identifier of the content, with the pantheon of its parent when a copy leaves it out.
    /// - Parameter decoder: Decoder to read data from.
    /// - Returns: The identifier.
    /// - Throws: `DecodingError` when the name, the source, or the pantheon is missing.
    static func decodeIdentifier(from decoder: any Decoder) throws -> Identifier {
        // {"name": "Tyr", "pantheon": "Norse", "source": "PHB"}, or
        // {"name": "Tyr", "source": "HB", "_copy": {"name": "Tyr", "pantheon": "Norse", "source": "PHB"}}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let copy = try container.decodeIfPresent(Copy<Self>.self, forKey: .copy)
        return try Identifier(
            container.decode(String.self, forKey: .name),
            pantheon: container.decodeIfPresent(Pantheon.self, forKey: .pantheon)
                ?? copy?.identifier.pantheon
                ?? container.decode(Pantheon.self, forKey: .pantheon),
            source: container.decode(String.self, forKey: .source),
        )
    }

    /// Makes the changes to one property.
    /// - Parameters:
    ///   - key: Key of the property.
    ///   - container: Container that holds the changes, under the key of the property that each is for.
    /// - Throws: `DecodingError` when the changes aren't valid or the property has none, and ``CopyError`` when a
    ///   change can't be made.
    mutating func change(_ key: CodingKeys, from container: KeyedDecodingContainer<CodingKeys>) throws {
        switch key {
        case .entries:
            let changes: [ListChange<Entry>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try entries.apply(change)
            }
        default:
            throw container.unsupportedChange(forKey: key)
        }
    }

    /// Takes the value of a key that a copy leaves out from the content it copies.
    /// - Parameters:
    ///   - key: Key that the copy leaves out.
    ///   - parent: Content that the copy starts from.
    mutating func inherit(_ key: CodingKeys, from parent: Self) {
        switch key {
        case .name, .source, .copy, .copyOf, .edition: break
        case .alias: alias = parent.alias
        case .reprintAlias: reprintAlias = parent.reprintAlias
        case .alignment: alignment = parent.alignment
        case .title: title = parent.title
        case .pantheon: pantheon = parent.pantheon
        case .category: category = parent.category
        case .domains: domains = parent.domains
        case .province: province = parent.province
        case .symbol: symbol = parent.symbol
        case .dogma: dogma = parent.dogma
        case .favoredWeapons: favoredWeapons = parent.favoredWeapons
        case .plane: plane = parent.plane
        case .worshipers: worshipers = parent.worshipers
        case .customProperties: customProperties = parent.customProperties
        case .entries: entries = parent.entries
        case .page: page = parent.page
        case .additionalSources: additionalSources = parent.additionalSources
        case .alternateNames: alternateNames = parent.alternateNames
        case .symbolImage: symbolImage = parent.symbolImage
        case .srd: srd = parent.srd
        case .srd52: srd52 = parent.srd52
        case .basicRules: basicRules = parent.basicRules
        case .basicRules2024: basicRules2024 = parent.basicRules2024
        case .isLegacy: isLegacy = parent.isLegacy
        case .extensionOf: extensionOf = parent.extensionOf
        case .hasPiety: hasPiety = parent.hasPiety
        }
    }
}
