//
//  Species+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Species: CopyableContent {
    /// Property that a copy of a species takes from its parent only when ``Copy/preserve`` holds it.
    public typealias PreservableProperty = PrintingProperty
}

extension Species: CopyDecodable {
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
        case .name, .source, .copy, .copyOf, .versionUIDs, .versionOf, .subspecies: break
        case .alias: alias = parent.alias
        case .page: page = parent.page
        case .otherSources: otherSources = parent.otherSources
        case .referenceSources: referenceSources = parent.referenceSources
        case .additionalSources: additionalSources = parent.additionalSources
        case .reprintedAs: reprintedAs = parent.reprintedAs
        case .edition: if source == parent.source { _edition = parent._edition }
        case .abilityScoreIncreases: abilityScoreIncreases = parent.abilityScoreIncreases
        case .sizes: sizes = parent.sizes
        case .speeds: speeds = parent.speeds
        case .abilityScoreIncreaseEntry: abilityScoreIncreaseEntry = parent.abilityScoreIncreaseEntry
        case .typeEntry: typeEntry = parent.typeEntry
        case .sizeEntry: sizeEntry = parent.sizeEntry
        case .speedEntry: speedEntry = parent.speedEntry
        case .entries: entries = parent.entries
        case .darkvision: senses[.darkvision] = parent.senses[.darkvision]
        case .blindsight: senses[.blindsight] = parent.senses[.blindsight]
        case .feats: feats = parent.feats
        case .traits: traits = parent.traits
        case .soundClip: soundClip = parent.soundClip
        case .languageProficiencies: languageProficiencies = parent.languageProficiencies
        case .skillProficiencies: skillProficiencies = parent.skillProficiencies
        case .toolProficiencies: toolProficiencies = parent.toolProficiencies
        case .skillToolLanguageProficiencies: skillToolLanguageProficiencies = parent.skillToolLanguageProficiencies
        case .expertise: expertise = parent.expertise
        case .weaponProficiencies: weaponProficiencies = parent.weaponProficiencies
        case .weaponMasteries, .weaponMasteriesProgression:
            // A copy has either the whole of its own or that of its parent.
            weaponMasteries = weaponMasteries ?? parent.weaponMasteries
        case .armorProficiencies: armorProficiencies = parent.armorProficiencies
        case .isLegacy: isLegacy = parent.isLegacy
        case .lineage: lineage = parent.lineage
        case .heightAndWeight: heightAndWeight = parent.heightAndWeight
        case .startingEquipment: startingEquipment = parent.startingEquipment
        case .additionalSpells: additionalSpells = parent.additionalSpells
        case .damageResistances: damageResistances = parent.damageResistances
        case .damageImmunities: damageImmunities = parent.damageImmunities
        case .damageVulnerabilities: damageVulnerabilities = parent.damageVulnerabilities
        case .conditionImmunities: conditionImmunities = parent.conditionImmunities
        case .types: types = parent.types
        case .typeTags: typeTags = parent.typeTags
        case .age: age = parent.age
        case .hasFluff: hasFluff = parent.hasFluff
        case .hasFluffImages: hasFluffImages = parent.hasFluffImages
        case .versions: versions = parent.versions
        case .srd: srd = parent.srd
        case .srd52: srd52 = parent.srd52
        case .basicRules: basicRules = parent.basicRules
        case .basicRules2024: basicRules2024 = parent.basicRules2024
        }
    }
}

extension Species: VersionDecodable {
    /// Removes a source from the others that the content comes from, and those that add to or reference it.
    /// - Parameter source: Source to remove.
    mutating func removeSource(_ source: String) {
        otherSources = otherSources.filter { $0.source != source }
        additionalSources = additionalSources.filter { $0.source != source }
        referenceSources = referenceSources.filter { $0 != source }
    }
}
