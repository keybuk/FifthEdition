//
//  SubclassFeature+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

extension SubclassFeature: CopyableContent {
    /// Property that a copy of a subclass feature takes from its parent only when ``Copy/preserve`` holds it.
    public typealias PreservableProperty = PrintingProperty
}

extension SubclassFeature: CopyDecodable {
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
        case .name, .source, .className, .classSource, .subclassShortName, .subclassSource,
             .level, .copy, .copyOf, .edition: break
        case .headingDepth: headingDepth = parent.headingDepth
        case .page: page = parent.page
        case .form: form = parent.form
        case .entries: entries = parent.entries
        case .isClassFeatureVariant: isClassFeatureVariant = parent.isClassFeatureVariant
        case .isGainedAtNextFeatureLevel: isGainedAtNextFeatureLevel = parent.isGainedAtNextFeatureLevel
        case .otherSources: otherSources = parent.otherSources
        case .referenceSources: referenceSources = parent.referenceSources
        case .cost: cost = parent.cost
        case .srd: srd = parent.srd
        case .srd52: srd52 = parent.srd52
        case .basicRules: basicRules = parent.basicRules
        case .basicRules2024: basicRules2024 = parent.basicRules2024
        case .languageProficiencies: languageProficiencies = parent.languageProficiencies
        case .skillProficiencies: skillProficiencies = parent.skillProficiencies
        case .weaponProficiencies: weaponProficiencies = parent.weaponProficiencies
        case .weaponMasteries, .weaponMasteriesProgression:
            // A copy has either the whole of its own or that of its parent.
            weaponMasteries = weaponMasteries ?? parent.weaponMasteries
        case .armorProficiencies: armorProficiencies = parent.armorProficiencies
        case .toolProficiencies: toolProficiencies = parent.toolProficiencies
        case .savingThrowProficiencies: savingThrowProficiencies = parent.savingThrowProficiencies
        case .expertise: expertise = parent.expertise
        case .damageResistances: damageResistances = parent.damageResistances
        case .damageImmunities: damageImmunities = parent.damageImmunities
        case .damageVulnerabilities: damageVulnerabilities = parent.damageVulnerabilities
        case .conditionImmunities: conditionImmunities = parent.conditionImmunities
        case .resources: resources = parent.resources
        case .reprintedAs: reprintedAs = parent.reprintedAs
        }
    }
}
