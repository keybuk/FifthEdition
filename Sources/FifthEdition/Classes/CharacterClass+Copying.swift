//
//  CharacterClass+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

extension CharacterClass: CopyableContent {
    /// Property that a copy of a class takes from its parent only when ``Copy/preserve`` holds it.
    public typealias PreservableProperty = PrintingProperty
}

extension CharacterClass: CopyDecodable {
    /// Makes the changes to one property.
    /// - Parameters:
    ///   - key: Key of the property.
    ///   - container: Container that holds the changes, under the key of the property that each is for.
    /// - Throws: `DecodingError` when the changes aren't valid or the property has none, and ``CopyError`` when a
    ///   change can't be made.
    mutating func change(_ key: CodingKeys, from container: KeyedDecodingContainer<CodingKeys>) throws {
        switch key {
        case .tableGroups:
            let changes: [ListChange<ClassTableGroup>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try tableGroups.apply(change)
            }
        case .features:
            let changes: [ListChange<Feature>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try features.apply(change)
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
        case .name, .source, .copy, .copyOf, .versionUIDs, .versionOf: break
        case .alias: alias = parent.alias
        case .otherSources: otherSources = parent.otherSources
        case .referenceSources: referenceSources = parent.referenceSources
        case .edition: if source == parent.source { _edition = parent._edition }
        case .hasReprint: hasReprint = parent.hasReprint
        case .reprintedAs: reprintedAs = parent.reprintedAs
        case .reskinOf: reskinOf = parent.reskinOf
        case .subclassesFrom: subclassesFrom = parent.subclassesFrom
        case .classGroups: classGroups = parent.classGroups
        case .isSidekick: isSidekick = parent.isSidekick
        case .isHero: isHero = parent.isHero
        case .hitDie: hitDie = parent.hitDie
        case .savingThrows: savingThrows = parent.savingThrows
        case .tableGroups: tableGroups = parent.tableGroups
        case .startingProficiencies: startingProficiencies = parent.startingProficiencies
        case .startingEquipment: startingEquipment = parent.startingEquipment
        case .requirements: requirements = parent.requirements
        case .primaryAbility: primaryAbility = parent.primaryAbility
        case .multiclassing: multiclassing = parent.multiclassing
        case .casterProgression: inherit(\.progression, of: \.spellcasting, from: parent, empty: Spellcasting())
        case .spellcastingAbility: inherit(\.ability, of: \.spellcasting, from: parent, empty: Spellcasting())
        case .cantripsKnown: inherit(\.cantripsKnown, of: \.spellcasting, from: parent, empty: Spellcasting())
        case .preparedSpellsFormula:
            inherit(\.preparedSpellsFormula, of: \.spellcasting, from: parent, empty: Spellcasting())
        case .preparedSpells: inherit(\.preparedSpells, of: \.spellcasting, from: parent, empty: Spellcasting())
        case .preparedSpellsChange:
            inherit(\.preparedSpellsChange, of: \.spellcasting, from: parent, empty: Spellcasting())
        case .spellsKnown: inherit(\.spellsKnown, of: \.spellcasting, from: parent, empty: Spellcasting())
        case .fixedSpellsKnown: inherit(\.fixedSpellsKnown, of: \.spellcasting, from: parent, empty: Spellcasting())
        case .canFixedSpellsBeLowerLevel:
            inherit(\.canFixedSpellsBeLowerLevel, of: \.spellcasting, from: parent, empty: Spellcasting())
        case .fixedSpellsKnownByLevel:
            inherit(\.fixedSpellsKnownByLevel, of: \.spellcasting, from: parent, empty: Spellcasting())
        case .optionalFeatures: optionalFeatures = parent.optionalFeatures
        case .feats: feats = parent.feats
        case .hasWeaponMasteries, .weaponMasteries: weaponMasteries = parent.weaponMasteries
        case .features: features = parent.features
        case .subclassTitle: subclassTitle = parent.subclassTitle
        case .page: page = parent.page
        case .additionalSpells: additionalSpells = parent.additionalSpells
        case .versions: versions = parent.versions
        case .hasFluff: hasFluff = parent.hasFluff
        case .hasFluffImages: hasFluffImages = parent.hasFluffImages
        case .srd: srd = parent.srd
        case .srd52: srd52 = parent.srd52
        case .basicRules: basicRules = parent.basicRules
        case .basicRules2024: basicRules2024 = parent.basicRules2024
        case .spellList: spellList = parent.spellList
        case .otherRequirements: otherRequirements = parent.otherRequirements
        }
    }
}

extension CharacterClass: VersionDecodable {
    /// Removes a source from the others that the content comes from, and those that reference it.
    /// - Parameter source: Source to remove.
    mutating func removeSource(_ source: String) {
        otherSources = otherSources.filter { $0.source != source }
        referenceSources = referenceSources.filter { $0 != source }
    }
}
