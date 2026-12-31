//
//  Reward+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

extension Reward: CopyableContent {
    /// Property that a copy of a reward takes from its parent only when ``Copy/preserve`` holds it.
    public typealias PreservableProperty = PrintingProperty
}

extension Reward: CopyDecodable {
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
        case .otherSources: otherSources = parent.otherSources
        case .referenceSources: referenceSources = parent.referenceSources
        case .page: page = parent.page
        case .isLegacy: isLegacy = parent.isLegacy
        case .reprintedAs: reprintedAs = parent.reprintedAs
        case .type: type = parent.type
        case .abilityScoreAdjustment: abilityScoreAdjustment = parent.abilityScoreAdjustment
        case .rarity: rarity = parent.rarity
        case .additionalSpells: additionalSpells = parent.additionalSpells
        case .entries: entries = parent.entries
        case .seeAlsoFacilities: seeAlsoFacilities = parent.seeAlsoFacilities
        case .hasFluff: hasFluff = parent.hasFluff
        case .hasFluffImages: hasFluffImages = parent.hasFluffImages
        }
    }
}
