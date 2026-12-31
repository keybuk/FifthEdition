//
//  Recipe+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

extension Recipe: CopyableContent {
    /// Property that a copy of a recipe takes from its parent only when ``Copy/preserve`` holds it.
    public typealias PreservableProperty = PrintingProperty
}

extension Recipe: CopyDecodable {
    /// Makes the changes to one property.
    /// - Parameters:
    ///   - key: Key of the property.
    ///   - container: Container that holds the changes, under the key of the property that each is for.
    /// - Throws: `DecodingError` when the changes aren't valid or the property has none, and ``CopyError`` when a
    ///   change can't be made.
    mutating func change(_ key: CodingKeys, from container: KeyedDecodingContainer<CodingKeys>) throws {
        switch key {
        case .ingredients:
            let changes: [ListChange<Entry>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try ingredients.apply(change)
            }
        case .equipment:
            let changes: [ListChange<Entry>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try equipment.apply(change)
            }
        case .instructions:
            let changes: [ListChange<Entry>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try instructions.apply(change)
            }
        case .cooksNotes:
            let changes: [ListChange<Entry>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try cooksNotes.apply(change)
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
        case .time: time = parent.time
        case .serves: serves = parent.serves
        case .makes: makes = parent.makes
        case .ingredients: ingredients = parent.ingredients
        case .equipment: equipment = parent.equipment
        case .instructions: instructions = parent.instructions
        case .cooksNotes: cooksNotes = parent.cooksNotes
        case .type: type = parent.type
        case .diet: diet = parent.diet
        case .miscTags: miscTags = parent.miscTags
        case .allergenGroups: allergenGroups = parent.allergenGroups
        case .dishTypes: dishTypes = parent.dishTypes
        case .hasFluff: hasFluff = parent.hasFluff
        case .hasFluffImages: hasFluffImages = parent.hasFluffImages
        }
    }
}
