//
//  BastionFacility+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

extension BastionFacility: CopyableContent {
    /// Property that a copy of a facility takes from its parent only when ``Copy/preserve`` holds it.
    public typealias PreservableProperty = PrintingProperty
}

extension BastionFacility: CopyDecodable {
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
        case .spaces:
            let changes: [SetChange<Space>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try spaces.apply(change)
            }
        case .hirelings:
            let changes: [SetChange<HirelingCount>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try hirelings.apply(change)
            }
        case .orders:
            let changes: [SetChange<Order>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try orders.apply(change)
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
        case .otherSources: otherSources = parent.otherSources
        case .referenceSources: referenceSources = parent.referenceSources
        case .page: page = parent.page
        case .srd: srd = parent.srd
        case .srd52: srd52 = parent.srd52
        case .basicRules: basicRules = parent.basicRules
        case .basicRules2024: basicRules2024 = parent.basicRules2024
        case .reprintedAs: reprintedAs = parent.reprintedAs
        case .type: type = parent.type
        case .level: level = parent.level
        case .prerequisites: prerequisites = parent.prerequisites
        case .spaces: spaces = parent.spaces
        case .hirelings: hirelings = parent.hirelings
        case .orders: orders = parent.orders
        case .entries: entries = parent.entries
        case .hasFluff: hasFluff = parent.hasFluff
        case .hasFluffImages: hasFluffImages = parent.hasFluffImages
        }
    }
}
