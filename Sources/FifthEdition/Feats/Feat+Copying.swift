//
//  Feat+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Feat: CopyableContent {
    /// Property that a copy of a feat takes from its parent only when ``Copy/preserve`` holds it.
    public typealias PreservableProperty = PrintedProperty
}

extension Feat: CopyDecodable {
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
        case .name, .source, .copy: break
        case .alias: alias = parent.alias
        case .prerequisites: prerequisites = parent.prerequisites
        case .additionalSources: additionalSources = parent.additionalSources
        case .page: page = parent.page
        case .entries: entries = parent.entries
        case .abilityScoreIncreases: abilityScoreIncreases = parent.abilityScoreIncreases
        case .otherSources: otherSources = parent.otherSources
        case .referenceSources: referenceSources = parent.referenceSources
        case .reprintedAs: reprintedAs = parent.reprintedAs
        case .repeatable: repeatable = parent.repeatable
        // These belong to repeatable.
        case .repeatableNote, .isRepeatableHidden: break
        case .category: category = parent.category
        case .additionalSpells: additionalSpells = parent.additionalSpells
        case .languageProficiencies: languageProficiencies = parent.languageProficiencies
        case .skillProficiencies: skillProficiencies = parent.skillProficiencies
        case .weaponProficiencies: weaponProficiencies = parent.weaponProficiencies
        case .armorProficiencies: armorProficiencies = parent.armorProficiencies
        case .toolProficiencies: toolProficiencies = parent.toolProficiencies
        case .skillToolLanguageProficiencies: skillToolLanguageProficiencies = parent.skillToolLanguageProficiencies
        case .savingThrowProficiencies: savingThrowProficiencies = parent.savingThrowProficiencies
        case .optionalFeatures: optionalFeatures = parent.optionalFeatures
        case .feats: feats = parent.feats
        case .expertise: expertise = parent.expertise
        case .damageResistances: damageResistances = parent.damageResistances
        case .damageImmunities: damageImmunities = parent.damageImmunities
        case .damageVulnerabilities: damageVulnerabilities = parent.damageVulnerabilities
        case .conditionImmunities: conditionImmunities = parent.conditionImmunities
        case .senses: senses = parent.senses
        case .bonusSenses: bonusSenses = parent.bonusSenses
        case .traits: traits = parent.traits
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

extension Feat: VersionDecodable {
    /// Makes a change to all of the text of the content.
    /// - Parameter change: Change to make.
    /// - Throws: ``CopyError`` when the change can't be made.
    mutating func change(_ change: TextChange) throws(CopyError) {
        entries = try entries.applying(each: change)
    }

    /// Removes a source from the others that the content comes from, and those that add to or reference it.
    /// - Parameter source: Source to remove.
    mutating func removeSource(_ source: String) {
        otherSources = otherSources.filter { $0.source != source }
        additionalSources = additionalSources.filter { $0.source != source }
        referenceSources = referenceSources.filter { $0 != source }
    }
}
