//
//  Background+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Background: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case source
        case page
        case reprintedAs
        case edition
        case prerequisites = "prerequisite"
        case skillProficiencies
        case toolProficiencies
        case languageProficiencies
        case skillToolLanguageProficiencies
        case weaponProficiencies
        case weaponMasteries = "itemMasteries"
        case weaponMasteriesProgression = "itemMasteriesProgression"
        case armorProficiencies
        case feats
        case entries
        case additionalSources
        case otherSources
        case referenceSources
        case startingEquipment
        case additionalSpells
        case abilityScoreIncreases = "ability"
        case fromFeature
        case hasFluff
        case hasFluffImages
        case srd
        case srd52
        case basicRules
        case basicRules2024
        case copy = "_copy"

        /// Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
        prerequisites = try container.decodeIfPresent([Prerequisite].self, forKey: .prerequisites) ?? []
        skillProficiencies = try container
            .decodeIfPresent([Proficiencies<Skill>].self, forKey: .skillProficiencies) ?? []
        toolProficiencies = try container.decodeIfPresent([Proficiencies<Tool>].self, forKey: .toolProficiencies) ?? []
        languageProficiencies = try container.decodeIfPresent(
            [Proficiencies<Language>].self,
            forKey: .languageProficiencies,
        ) ?? []
        skillToolLanguageProficiencies = try container.decodeIfPresent(
            [Proficiencies<SkillToolOrLanguage>].self,
            forKey: .skillToolLanguageProficiencies,
        ) ?? []
        weaponProficiencies = try container
            .decodeIfPresent([WeaponProficiencies].self, forKey: .weaponProficiencies) ?? []
        weaponMasteries = try container.contains(.weaponMasteries) || container.contains(.weaponMasteriesProgression)
            ? WeaponMasteries(from: decoder)
            : nil
        armorProficiencies = try container.decodeIfPresent(
            [Proficiencies<ArmorProficiency>].self,
            forKey: .armorProficiencies,
        ) ?? []
        feats = try container.decodeIfPresent([AdditionalFeats].self, forKey: .feats) ?? []
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        additionalSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .additionalSources) ?? []
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        startingEquipment = try container.decodeIfPresent([StartingEquipment].self, forKey: .startingEquipment) ?? []
        additionalSpells = try container.decodeIfPresent([AdditionalSpells].self, forKey: .additionalSpells) ?? []
        abilityScoreIncreases = try container.decodeIfPresent(
            [AbilityScoreIncrease].self,
            forKey: .abilityScoreIncreases,
        ) ?? []
        if container.contains(.fromFeature) {
            let featureContainer = try container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: .fromFeature)
            fromFeature = try featureContainer.allKeys.reduce(into: []) { properties, key in
                guard let property = FeatureProperty(rawValue: key.stringValue) else {
                    throw DecodingError.dataCorruptedError(
                        forKey: key,
                        in: featureContainer,
                        debugDescription: "Unknown property from feature: \(key.stringValue)",
                    )
                }
                if try featureContainer.decode(Bool.self, forKey: key) {
                    properties.insert(property)
                }
            }
        }
        hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
        hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages) ?? false
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        copyOf = try container.decodeIfPresent(UID.self, forKey: .copyOf)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encodeIfPresent(_edition, forKey: .edition)
        try container.encodeIfPresent(!prerequisites.isEmpty ? prerequisites : nil, forKey: .prerequisites)
        try container.encodeIfPresent(
            !skillProficiencies.isEmpty ? skillProficiencies : nil,
            forKey: .skillProficiencies,
        )
        try container.encodeIfPresent(!toolProficiencies.isEmpty ? toolProficiencies : nil, forKey: .toolProficiencies)
        try container.encodeIfPresent(
            !languageProficiencies.isEmpty ? languageProficiencies : nil,
            forKey: .languageProficiencies,
        )
        try container.encodeIfPresent(
            !skillToolLanguageProficiencies.isEmpty ? skillToolLanguageProficiencies : nil,
            forKey: .skillToolLanguageProficiencies,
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
        try container.encodeIfPresent(!feats.isEmpty ? feats : nil, forKey: .feats)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encodeIfPresent(!additionalSources.isEmpty ? additionalSources : nil, forKey: .additionalSources)
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(!startingEquipment.isEmpty ? startingEquipment : nil, forKey: .startingEquipment)
        try container.encodeIfPresent(!additionalSpells.isEmpty ? additionalSpells : nil, forKey: .additionalSpells)
        try container.encodeIfPresent(
            !abilityScoreIncreases.isEmpty ? abilityScoreIncreases : nil,
            forKey: .abilityScoreIncreases,
        )
        if !fromFeature.isEmpty {
            var featureContainer = container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: .fromFeature)
            for property in fromFeature {
                try featureContainer.encode(true, forKey: DynamicCodingKey(property.rawValue))
            }
        }
        try container.encodeIfPresent(hasFluff ? true : nil, forKey: .hasFluff)
        try container.encodeIfPresent(hasFluffImages ? true : nil, forKey: .hasFluffImages)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
        try container.encodeIfPresent(copyOf, forKey: .copyOf, configuration: .object)
    }
}
