//
//  LegendaryGroup+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension LegendaryGroup: CopyableContent {
    /// Property that a copy of a legendary group takes from its parent only when ``Copy/preserve`` holds it.
    public typealias PreservableProperty = PrintingProperty

    /// Template that a copy or version of a legendary group may apply.
    public typealias Template = LegendaryGroupTemplate
}

extension LegendaryGroup: CopyDecodable {
    /// Makes the changes of a template.
    /// - Parameter template: Template to apply.
    /// - Throws: ``CopyError`` when a change can't be made.
    mutating func apply(_ template: LegendaryGroupTemplate) throws(CopyError) {
        try apply(template.changes)
    }

    /// Makes the changes to one property.
    /// - Parameters:
    ///   - key: Key of the property.
    ///   - container: Container that holds the changes, under the key of the property that each is for.
    /// - Throws: `DecodingError` when the changes aren't valid or the property has none, and ``CopyError`` when a
    ///   change can't be made.
    mutating func change(_ key: CodingKeys, from container: KeyedDecodingContainer<CodingKeys>) throws {
        switch key {
        case .lairActions:
            let changes: [ListChange<Entry>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try lairActions.apply(change)
            }
        case .mythicEncounter:
            let changes: [ListChange<Entry>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try mythicEncounter.apply(change)
            }
        case .regionalEffects:
            let changes: [ListChange<Entry>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try regionalEffects.apply(change)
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
        case .name, .source, .copy: break
        case .page: page = parent.page
        case .additionalSources: additionalSources = parent.additionalSources
        case .lairActions: lairActions = parent.lairActions
        case .regionalEffects: regionalEffects = parent.regionalEffects
        case .mythicEncounter: mythicEncounter = parent.mythicEncounter
        case .versions: versions = parent.versions
        }
    }
}

extension LegendaryGroup: VersionDecodable {
    /// Makes a change to all of the text of the content.
    /// - Parameter change: Change to make.
    /// - Throws: ``CopyError`` when the change can't be made.
    mutating func change(_ change: TextChange) throws(CopyError) {
        lairActions = try lairActions.applying(each: change)
        regionalEffects = try regionalEffects.applying(each: change)
        mythicEncounter = try mythicEncounter.applying(each: change)
    }

    /// Removes a source from the others that the content comes from, and those that add to or reference it.
    /// - Parameter source: Source to remove.
    mutating func removeSource(_ source: String) {
        additionalSources = additionalSources.filter { $0.source != source }
    }
}
