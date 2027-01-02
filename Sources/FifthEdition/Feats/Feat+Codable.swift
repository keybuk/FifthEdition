//
//  Feat+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Feat: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case alias
        case prerequisites = "prerequisite"
        case source
        case additionalSources
        case page
        case entries
        case abilityScoreIncreases = "ability"
        case otherSources
        case referenceSources
        case reprintedAs
        case repeatable
        case repeatableNote
        case isRepeatableHidden = "repeatableHidden"
        case category
        case additionalSpells
        case languageProficiencies
        case skillProficiencies
        case weaponProficiencies
        case weaponMasteries = "itemMasteries"
        case weaponMasteriesProgression = "itemMasteriesProgression"
        case armorProficiencies
        case toolProficiencies
        case skillToolLanguageProficiencies
        case savingThrowProficiencies
        case optionalFeatures = "optionalfeatureProgression"
        case feats = "featProgression"
        case expertise
        case damageResistances = "resist"
        case damageImmunities = "immune"
        case damageVulnerabilities = "vulnerable"
        case conditionImmunities = "conditionImmune"
        case senses
        case bonusSenses
        case traits = "traitTags"
        case hasFluff
        case hasFluffImages
        case versions = "_versions"
        case srd
        case srd52
        case basicRules
        case basicRules2024
        case copy = "_copy"

        // Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
        case versionUIDs = "_versionUIDs"
        case versionOf = "_versionOf"
        case edition = "_edition"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        alias = try container.decodeIfPresent(Set<String>.self, forKey: .alias) ?? []
        prerequisites = try container.decodeIfPresent([Prerequisite].self, forKey: .prerequisites) ?? []
        source = try container.decode(String.self, forKey: .source)
        additionalSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .additionalSources) ?? []
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        abilityScoreIncreases = try container.decodeIfPresent(
            [AbilityScoreIncrease].self,
            forKey: .abilityScoreIncreases,
        ) ?? []
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        // repeatableNote and repeatableHidden are values stored in the Repeatable type.
        if try container.decodeIfPresent(Bool.self, forKey: .repeatable) == true {
            repeatable = try Repeatable(
                note: container.decodeIfPresent(String.self, forKey: .repeatableNote),
                isHidden: container.decodeIfPresent(Bool.self, forKey: .isRepeatableHidden) ?? false,
            )
        }
        category = try container.decodeIfPresent(FeatCategory.self, forKey: .category, configuration: .tag)
        additionalSpells = try container.decodeIfPresent([AdditionalSpells].self, forKey: .additionalSpells) ?? []
        languageProficiencies = try container.decodeIfPresent(
            [Proficiencies<Language>].self,
            forKey: .languageProficiencies,
        ) ?? []
        skillProficiencies = try container.decodeIfPresent(
            [Proficiencies<Skill>].self,
            forKey: .skillProficiencies,
        ) ?? []
        weaponProficiencies = try container.decodeIfPresent(
            [WeaponProficiencies].self,
            forKey: .weaponProficiencies,
        ) ?? []
        weaponMasteries = try container.contains(.weaponMasteries) || container.contains(.weaponMasteriesProgression)
            ? WeaponMasteries(from: decoder)
            : nil
        armorProficiencies = try container.decodeIfPresent(
            [Proficiencies<ArmorProficiency>].self,
            forKey: .armorProficiencies,
        ) ?? []
        toolProficiencies = try container.decodeIfPresent([Proficiencies<Tool>].self, forKey: .toolProficiencies) ?? []
        skillToolLanguageProficiencies = try container.decodeIfPresent(
            [Proficiencies<SkillToolOrLanguage>].self,
            forKey: .skillToolLanguageProficiencies,
        ) ?? []
        savingThrowProficiencies = try container.decodeIfPresent(
            [Proficiencies<Ability>].self,
            forKey: .savingThrowProficiencies,
        ) ?? []
        optionalFeatures = try container.decodeIfPresent(
            [FeatureProgression<OptionalFeatureType>].self,
            forKey: .optionalFeatures,
        ) ?? []
        feats = try container.decodeIfPresent([FeatureProgression<FeatCategory>].self, forKey: .feats) ?? []
        expertise = try container.decodeIfPresent([Proficiencies<SkillToolOrLanguage>].self, forKey: .expertise) ?? []
        damageResistances = try container.decodeIfPresent(
            Set<Susceptible>.self,
            forKey: .damageResistances,
            configuration: .damageResistance,
        ) ?? []
        damageImmunities = try container.decodeIfPresent(
            Set<Susceptible>.self,
            forKey: .damageImmunities,
            configuration: .damageImmunity,
        ) ?? []
        damageVulnerabilities = try container.decodeIfPresent(
            Set<Susceptible>.self,
            forKey: .damageVulnerabilities,
            configuration: .damageVulnerability,
        ) ?? []
        conditionImmunities = try container.decodeIfPresent(
            Set<Susceptible>.self,
            forKey: .conditionImmunities,
            configuration: .conditionImmunity,
        ) ?? []
        senses = try container.decodeSensesIfPresent(forKey: .senses)
        bonusSenses = try container.decodeSensesIfPresent(forKey: .bonusSenses)
        traits = try container.decodeIfPresent(Set<CharacterTrait>.self, forKey: .traits) ?? []
        hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
        hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages) ?? false
        versions = try container.decodeIfPresent([UID].self, forKey: .versionUIDs)
            ?? VersionElement.elements(from: decoder).map { try $0.uid(in: source) }
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        copyOf = try container.decodeIfPresent(UID.self, forKey: .copyOf)
        versionOf = try container.decodeIfPresent(UID.self, forKey: .versionOf)
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(!alias.isEmpty ? alias : nil, forKey: .alias)
        try container.encodeIfPresent(!prerequisites.isEmpty ? prerequisites : nil, forKey: .prerequisites)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(!additionalSources.isEmpty ? additionalSources : nil, forKey: .additionalSources)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encodeIfPresent(
            !abilityScoreIncreases.isEmpty ? abilityScoreIncreases : nil,
            forKey: .abilityScoreIncreases,
        )
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encodeIfPresent(repeatable != nil ? true : nil, forKey: .repeatable)
        try container.encodeIfPresent(repeatable?.note, forKey: .repeatableNote)
        try container.encodeIfPresent(repeatable?.isHidden == true ? true : nil, forKey: .isRepeatableHidden)
        try container.encodeIfPresent(category, forKey: .category, configuration: .tag)
        try container.encodeIfPresent(!additionalSpells.isEmpty ? additionalSpells : nil, forKey: .additionalSpells)
        try container.encodeIfPresent(
            !languageProficiencies.isEmpty ? languageProficiencies : nil,
            forKey: .languageProficiencies,
        )
        try container.encodeIfPresent(
            !skillProficiencies.isEmpty ? skillProficiencies : nil,
            forKey: .skillProficiencies,
        )
        try container.encodeIfPresent(
            !weaponProficiencies.isEmpty ? weaponProficiencies : nil,
            forKey: .weaponProficiencies,
        )
        try weaponMasteries?.encode(to: encoder)
        try container.encodeIfPresent(
            !armorProficiencies.isEmpty ? armorProficiencies : nil,
            forKey: .armorProficiencies,
        )
        try container.encodeIfPresent(!toolProficiencies.isEmpty ? toolProficiencies : nil, forKey: .toolProficiencies)
        try container.encodeIfPresent(
            !skillToolLanguageProficiencies.isEmpty ? skillToolLanguageProficiencies : nil,
            forKey: .skillToolLanguageProficiencies,
        )
        try container.encodeIfPresent(
            !savingThrowProficiencies.isEmpty ? savingThrowProficiencies : nil,
            forKey: .savingThrowProficiencies,
        )
        try container.encodeIfPresent(!optionalFeatures.isEmpty ? optionalFeatures : nil, forKey: .optionalFeatures)
        try container.encodeIfPresent(!feats.isEmpty ? feats : nil, forKey: .feats)
        try container.encodeIfPresent(!expertise.isEmpty ? expertise : nil, forKey: .expertise)
        try container.encodeIfPresent(
            !damageResistances.isEmpty ? damageResistances : nil,
            forKey: .damageResistances,
            configuration: .damageResistance,
        )
        try container.encodeIfPresent(
            !damageImmunities.isEmpty ? damageImmunities : nil,
            forKey: .damageImmunities,
            configuration: .damageImmunity,
        )
        try container.encodeIfPresent(
            !damageVulnerabilities.isEmpty ? damageVulnerabilities : nil,
            forKey: .damageVulnerabilities,
            configuration: .damageVulnerability,
        )
        try container.encodeIfPresent(
            !conditionImmunities.isEmpty ? conditionImmunities : nil,
            forKey: .conditionImmunities,
            configuration: .conditionImmunity,
        )
        try container.encodeSensesIfPresent(senses, forKey: .senses)
        try container.encodeSensesIfPresent(bonusSenses, forKey: .bonusSenses)
        try container.encodeIfPresent(!traits.isEmpty ? traits : nil, forKey: .traits)
        try container.encodeIfPresent(hasFluff ? true : nil, forKey: .hasFluff)
        try container.encodeIfPresent(hasFluffImages ? true : nil, forKey: .hasFluffImages)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
        try container.encodeIfPresent(copyOf, forKey: .copyOf, configuration: .object)
        try container.encodeIfPresent(!versions.isEmpty ? versions : nil, forKey: .versionUIDs, configuration: .object)
        try container.encodeIfPresent(versionOf, forKey: .versionOf, configuration: .object)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
