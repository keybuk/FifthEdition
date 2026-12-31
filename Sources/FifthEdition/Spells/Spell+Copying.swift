//
//  Spell+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

extension Spell: CopyableContent {
    /// Property that a copy of a spell takes from its parent only when ``Copy/preserve`` holds it.
    public typealias PreservableProperty = PrintingProperty
}

extension Spell: CopyDecodable {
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
        case .entriesHigherLevel:
            let changes: [ListChange<Entry>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try entriesHigherLevel.apply(change)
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
        case .level: level = parent.level
        case .school: school = parent.school
        case .subschools: subschools = parent.subschools
        case .meta:
            canBeRitual = parent.canBeRitual
            isTechnomagic = parent.isTechnomagic
        case .castingTime: castingTime = parent.castingTime
        case .range: range = parent.range
        case .components: components = parent.components
        case .duration: duration = parent.duration
        case .entries: entries = parent.entries
        case .entriesHigherLevel: entriesHigherLevel = parent.entriesHigherLevel
        case .page: page = parent.page
        case .additionalSources: additionalSources = parent.additionalSources
        case .otherSources: otherSources = parent.otherSources
        case .referenceSources: referenceSources = parent.referenceSources
        case .reprintedAs: reprintedAs = parent.reprintedAs
        case .damageInflict: damageInflict = parent.damageInflict
        case .damageResist: damageResist = parent.damageResist
        case .damageImmune: damageImmune = parent.damageImmune
        case .damageVulnerable: damageVulnerable = parent.damageVulnerable
        case .conditionInflict: conditionInflict = parent.conditionInflict
        case .conditionImmune: conditionImmune = parent.conditionImmune
        case .savingThrow: savingThrow = parent.savingThrow
        case .abilityCheck: abilityCheck = parent.abilityCheck
        case .spellAttack: spellAttack = parent.spellAttack
        case .areaTags: areaTags = parent.areaTags
        case .miscTags: miscTags = parent.miscTags
        case .affectsCreatureType: affectsCreatureType = parent.affectsCreatureType
        case .isLegacy: isLegacy = parent.isLegacy
        case .leveledDice: leveledDice = parent.leveledDice
        case .hasFluff: hasFluff = parent.hasFluff
        case .hasFluffImages: hasFluffImages = parent.hasFluffImages
        case .srd: srd = parent.srd
        case .srd52: srd52 = parent.srd52
        case .basicRules: basicRules = parent.basicRules
        case .basicRules2024: basicRules2024 = parent.basicRules2024
        }
    }
}
