//
//  SubclassFeature+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension SubclassFeature: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case source
        case className
        case classSource
        case subclassShortName
        case subclassSource
        case level
        case headingDepth = "header"
        case page
        case form = "type"
        case entries
        case isClassFeatureVariant
        case isGainedAtNextFeatureLevel = "isGainAtNextFeatureLevel"
        case otherSources
        case referenceSources
        case cost = "consumes"
        case srd
        case srd52
        case basicRules
        case basicRules2024
        case copy = "_copy"

        // Used by homebrew.
        case languageProficiencies
        case skillProficiencies
        case weaponProficiencies
        case weaponMasteries = "itemMasteries"
        case weaponMasteriesProgression = "itemMasteriesProgression"
        case armorProficiencies
        case toolProficiencies
        case savingThrowProficiencies
        case expertise
        case damageResistances = "resist"
        case damageImmunities = "immune"
        case damageVulnerabilities = "vulnerable"
        case conditionImmunities = "conditionImmune"
        case resources

        /// Not a property of features in the schema, but one that all published content has.
        case reprintedAs

        /// Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
        case edition = "_edition"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        subclass = try Subclass.Identifier(
            container.decode(String.self, forKey: .subclassShortName),
            characterClass: UID(
                container.decode(String.self, forKey: .className),
                source: container.decode(String.self, forKey: .classSource),
            ),
            source: container.decode(String.self, forKey: .subclassSource),
        )
        level = try container.decode(Int.self, forKey: .level)
        headingDepth = try container.decodeIfPresent(Int.self, forKey: .headingDepth)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        form = try container.decodeIfPresent(ClassFeature.Form.self, forKey: .form)
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        isClassFeatureVariant = try container.decodeIfPresent(Bool.self, forKey: .isClassFeatureVariant) ?? false
        isGainedAtNextFeatureLevel = try container
            .decodeIfPresent(Bool.self, forKey: .isGainedAtNextFeatureLevel) ?? false
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        cost = try container.decodeIfPresent(ResourceCost.self, forKey: .cost)
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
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
        toolProficiencies = try container.decodeIfPresent(
            [Proficiencies<Tool>].self,
            forKey: .toolProficiencies,
        ) ?? []
        savingThrowProficiencies = try container.decodeIfPresent(
            [Proficiencies<Ability>].self,
            forKey: .savingThrowProficiencies,
        ) ?? []
        expertise = try container.decodeIfPresent(
            [Proficiencies<SkillToolOrLanguage>].self,
            forKey: .expertise,
        ) ?? []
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
        resources = try container.decodeIfPresent([ResourcePool].self, forKey: .resources) ?? []
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        copyOf = try container.decodeIfPresent(Identifier.self, forKey: .copyOf)
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encode(subclass.characterClass.name, forKey: .className)
        try container.encode(subclass.characterClass.source, forKey: .classSource)
        try container.encode(subclass.shortName, forKey: .subclassShortName)
        try container.encode(subclass.source, forKey: .subclassSource)
        try container.encode(level, forKey: .level)
        try container.encodeIfPresent(headingDepth, forKey: .headingDepth)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(form, forKey: .form)
        try container.encode(entries, forKey: .entries)
        try container.encodeIfPresent(isClassFeatureVariant ? true : nil, forKey: .isClassFeatureVariant)
        try container.encodeIfPresent(isGainedAtNextFeatureLevel ? true : nil, forKey: .isGainedAtNextFeatureLevel)
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(cost, forKey: .cost)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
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
        try container.encodeIfPresent(
            !toolProficiencies.isEmpty ? toolProficiencies : nil,
            forKey: .toolProficiencies,
        )
        try container.encodeIfPresent(
            !savingThrowProficiencies.isEmpty ? savingThrowProficiencies : nil,
            forKey: .savingThrowProficiencies,
        )
        try container.encodeIfPresent(
            !expertise.isEmpty ? expertise : nil,
            forKey: .expertise,
        )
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
        try container.encodeIfPresent(!resources.isEmpty ? resources : nil, forKey: .resources)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encodeIfPresent(copyOf, forKey: .copyOf)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
