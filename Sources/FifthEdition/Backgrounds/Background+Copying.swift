//
//  Background+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Background: CopyableContent {
    /// Property that a copy of a background takes from its parent only when ``Copy/preserve`` holds it.
    public typealias PreservableProperty = PrintingProperty
}

extension Background: CopyDecodable {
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
        case .name, .source, .copy, .copyOf: break
        case .page: page = parent.page
        case .reprintedAs: reprintedAs = parent.reprintedAs
        case .edition: if source == parent.source { _edition = parent._edition }
        case .prerequisites: prerequisites = parent.prerequisites
        case .skillProficiencies: skillProficiencies = parent.skillProficiencies
        case .toolProficiencies: toolProficiencies = parent.toolProficiencies
        case .languageProficiencies: languageProficiencies = parent.languageProficiencies
        case .skillToolLanguageProficiencies: skillToolLanguageProficiencies = parent.skillToolLanguageProficiencies
        case .weaponProficiencies: weaponProficiencies = parent.weaponProficiencies
        case .weaponMasteries, .weaponMasteriesProgression:
            // A copy has either the whole of its own or that of its parent.
            weaponMasteries = weaponMasteries ?? parent.weaponMasteries
        case .armorProficiencies: armorProficiencies = parent.armorProficiencies
        case .feats: feats = parent.feats
        case .entries: entries = parent.entries
        case .additionalSources: additionalSources = parent.additionalSources
        case .otherSources: otherSources = parent.otherSources
        case .referenceSources: referenceSources = parent.referenceSources
        case .startingEquipment: startingEquipment = parent.startingEquipment
        case .additionalSpells: additionalSpells = parent.additionalSpells
        case .abilityScoreIncreases: abilityScoreIncreases = parent.abilityScoreIncreases
        case .fromFeature: fromFeature = parent.fromFeature
        case .hasFluff: hasFluff = parent.hasFluff
        case .hasFluffImages: hasFluffImages = parent.hasFluffImages
        case .srd: srd = parent.srd
        case .srd52: srd52 = parent.srd52
        case .basicRules: basicRules = parent.basicRules
        case .basicRules2024: basicRules2024 = parent.basicRules2024
        }
    }
}
