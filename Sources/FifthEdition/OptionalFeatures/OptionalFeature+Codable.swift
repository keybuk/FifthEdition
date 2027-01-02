//
//  OptionalFeature+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension OptionalFeature: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case prerequisites = "prerequisite"
        case entries
        // TODO: previousVersion.
        case source
        case page
        case types = "featureType"
        case otherSources
        case referenceSources
        case isLegacy = "legacy"
        case reprintedAs
        case isClassFeatureVariant
        case additionalSpells
        case languageProficiencies
        case skillProficiencies
        case weaponProficiencies
        case weaponMasteries = "itemMasteries"
        case weaponMasteriesProgression = "itemMasteriesProgression"
        case armorProficiencies
        case toolProficiencies
        case skillToolLanguageProficiencies
        case cost = "consumes"
        case senses
        case optionalFeatures = "optionalfeatureProgression"
        case feats = "featProgression"
        case expertise
        case damageResistances = "resist"
        case damageImmunities = "immune"
        case damageVulnerabilities = "vulnerable"
        case conditionImmunities = "conditionImmune"
        case hasFluff
        case hasFluffImages
        case srd
        case srd52
        case basicRules
        case basicRules2024
        // TODO: _copy.

        /// Added by FifthEdition, and not part of the schema.
        case edition = "_edition"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        prerequisites = try container.decodeIfPresent([Prerequisite].self, forKey: .prerequisites) ?? []
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        types = try container.decodeIfPresent(Set<OptionalFeatureType>.self, forKey: .types, configuration: .tag) ?? []
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        isLegacy = try container.decodeIfPresent(Bool.self, forKey: .isLegacy) ?? false
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        isClassFeatureVariant = try container.decodeIfPresent(Bool.self, forKey: .isClassFeatureVariant) ?? false
        additionalSpells = try container.decodeIfPresent([AdditionalSpells].self, forKey: .additionalSpells) ?? []
        languageProficiencies = try container.decodeIfPresent(
            [Proficiencies<Language>].self,
            forKey: .languageProficiencies,
        ) ?? []
        skillProficiencies = try container
            .decodeIfPresent([Proficiencies<Skill>].self, forKey: .skillProficiencies) ?? []
        weaponProficiencies = try container
            .decodeIfPresent([WeaponProficiencies].self, forKey: .weaponProficiencies) ?? []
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
        cost = try container.decodeIfPresent(ResourceCost.self, forKey: .cost)
        senses = try container.decodeSensesIfPresent(forKey: .senses)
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
        hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
        hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages) ?? false
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(!prerequisites.isEmpty ? prerequisites : nil, forKey: .prerequisites)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(!types.isEmpty ? types : nil, forKey: .types, configuration: .tag)
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(isLegacy ? true : nil, forKey: .isLegacy)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encodeIfPresent(isClassFeatureVariant ? true : nil, forKey: .isClassFeatureVariant)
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
        try container.encodeIfPresent(cost, forKey: .cost)
        try container.encodeSensesIfPresent(senses, forKey: .senses)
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
        try container.encodeIfPresent(hasFluff ? true : nil, forKey: .hasFluff)
        try container.encodeIfPresent(hasFluffImages ? true : nil, forKey: .hasFluffImages)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
