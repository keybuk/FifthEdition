//
//  Subspecies+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Subspecies: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case alias
        case source
        case page
        case otherSources
        case referenceSources
        case additionalSources
        case reprintedAs
        case edition
        case abilityScoreIncreases = "ability"
        case sizes = "size"
        case speeds = "speed"
        case abilityScoreIncreaseEntry = "abilityEntry"
        case typeEntry = "creatureTypesEntry"
        case sizeEntry
        case speedEntry
        case entries
        case darkvision
        case blindsight
        case feats
        case traits = "traitTags"
        case soundClip
        case languageProficiencies
        case skillProficiencies
        case toolProficiencies
        case skillToolLanguageProficiencies
        case expertise
        case weaponProficiencies
        case weaponMasteries = "itemMasteries"
        case weaponMasteriesProgression = "itemMasteriesProgression"
        case armorProficiencies
        case isLegacy = "legacy"
        case lineage
        case heightAndWeight
        case startingEquipment
        case additionalSpells
        case damageResistances = "resist"
        case damageImmunities = "immune"
        case damageVulnerabilities = "vulnerable"
        case conditionImmunities = "conditionImmune"
        case types = "creatureTypes"
        case typeTags = "creatureTypeTags"
        case age
        case hasFluff
        case hasFluffImages
        case versions = "_versions"
        case srd
        case srd52
        case basicRules
        case basicRules2024
        case speciesName = "raceName"
        case speciesSource = "raceSource"
        case replacedProperties = "overwrite"
        case copy = "_copy"

        // Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
        case versionUIDs = "_versionUIDs"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let speciesName = try container.decodeIfPresent(String.self, forKey: .speciesName)
        let speciesSource = try container.decodeIfPresent(String.self, forKey: .speciesSource)
        if let speciesName, let speciesSource {
            species = UID(speciesName, source: speciesSource)
        } else if container.contains(.copy) {
            // A copy takes the species of its parent, once decoded.
            species = UID("", source: "")
        } else {
            throw DecodingError.keyNotFound(CodingKeys.speciesName, .init(
                codingPath: container.codingPath,
                debugDescription: "Subspecies has no species",
            ))
        }

        name = try container.decodeIfPresent(String.self, forKey: .name) ?? species.name
        alias = try container.decodeIfPresent(Set<String>.self, forKey: .alias) ?? []
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        additionalSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .additionalSources) ?? []
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
        abilityScoreIncreases = try container.decodeIfPresent(
            [AbilityScoreIncrease].self,
            forKey: .abilityScoreIncreases,
        ) ?? []
        if let sizes = try container.decodeIfPresent(Set<Size>.self, forKey: .sizes) {
            self.sizes = Sizes(sizes)
        }
        speeds = try container.decodeIfPresent(Speeds.self, forKey: .speeds)
        abilityScoreIncreaseEntry = try container.decodeStatEntryIfPresent(forKey: .abilityScoreIncreaseEntry)
        typeEntry = try container.decodeStatEntryIfPresent(forKey: .typeEntry)
        sizeEntry = try container.decodeStatEntryIfPresent(forKey: .sizeEntry)
        speedEntry = try container.decodeStatEntryIfPresent(forKey: .speedEntry)
        let elements = try container.decodeIfPresent([TraitElement].self, forKey: .entries) ?? []
        entries = elements.map(\.entry)
        replacedTraits = elements.reduce(into: [:]) { replacedTraits, element in
            if let replacedName = element.replacedName {
                replacedTraits[element.entry.name] = replacedName
            }
        }
        senses[.darkvision] = try container.decodeIfPresent(Int.self, forKey: .darkvision)
        senses[.blindsight] = try container.decodeIfPresent(Int.self, forKey: .blindsight)
        feats = try container.decodeIfPresent([AdditionalFeats].self, forKey: .feats) ?? []
        traits = try container.decodeIfPresent(Set<CharacterTrait>.self, forKey: .traits) ?? []
        soundClip = try container.decodeIfPresent(MediaHref.self, forKey: .soundClip)
        languageProficiencies = try container.decodeIfPresent(
            [Proficiencies<Language>].self,
            forKey: .languageProficiencies,
        ) ?? []
        skillProficiencies = try container
            .decodeIfPresent([Proficiencies<Skill>].self, forKey: .skillProficiencies) ?? []
        toolProficiencies = try container.decodeIfPresent([Proficiencies<Tool>].self, forKey: .toolProficiencies) ?? []
        skillToolLanguageProficiencies = try container.decodeIfPresent(
            [Proficiencies<SkillToolOrLanguage>].self,
            forKey: .skillToolLanguageProficiencies,
        ) ?? []
        expertise = try container.decodeIfPresent([Proficiencies<SkillToolOrLanguage>].self, forKey: .expertise) ?? []
        weaponProficiencies = try container
            .decodeIfPresent([WeaponProficiencies].self, forKey: .weaponProficiencies) ?? []
        weaponMasteries = try container.contains(.weaponMasteries) || container.contains(.weaponMasteriesProgression)
            ? WeaponMasteries(from: decoder)
            : nil
        armorProficiencies = try container.decodeIfPresent(
            [Proficiencies<ArmorProficiency>].self,
            forKey: .armorProficiencies,
        ) ?? []
        isLegacy = try container.decodeIfPresent(Bool.self, forKey: .isLegacy) ?? false
        lineage = try container.decodeIfPresent(Species.Lineage.self, forKey: .lineage)
        heightAndWeight = try container.decodeIfPresent(Species.HeightAndWeight.self, forKey: .heightAndWeight)
        startingEquipment = try container.decodeIfPresent([StartingEquipment].self, forKey: .startingEquipment) ?? []
        additionalSpells = try container.decodeIfPresent([AdditionalSpells].self, forKey: .additionalSpells) ?? []
        damageResistances = if try container.decodeNilIfPresent(forKey: .damageResistances) {
            []
        } else {
            try container.decodeIfPresent(
                Set<Susceptible>.self,
                forKey: .damageResistances,
                configuration: .damageResistance,
            ) ?? []
        }
        damageImmunities = if try container.decodeNilIfPresent(forKey: .damageImmunities) {
            []
        } else {
            try container.decodeIfPresent(
                Set<Susceptible>.self,
                forKey: .damageImmunities,
                configuration: .damageImmunity,
            ) ?? []
        }
        damageVulnerabilities = if try container.decodeNilIfPresent(forKey: .damageVulnerabilities) {
            []
        } else {
            try container.decodeIfPresent(
                Set<Susceptible>.self,
                forKey: .damageVulnerabilities,
                configuration: .damageVulnerability,
            ) ?? []
        }
        conditionImmunities = if try container.decodeNilIfPresent(forKey: .conditionImmunities) {
            []
        } else {
            try container.decodeIfPresent(
                Set<Susceptible>.self,
                forKey: .conditionImmunities,
                configuration: .conditionImmunity,
            ) ?? []
        }
        if let types = try container.decodeIfPresent(Set<CreatureType>.self, forKey: .types) {
            self.types = CreatureTypes(types)
        }
        typeTags = try container.decodeIfPresent(Set<Tag>.self, forKey: .typeTags) ?? []
        age = try container.decodeIfPresent(Species.Age.self, forKey: .age)
        hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
        hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages) ?? false
        versions = try container.decodeIfPresent([UID].self, forKey: .versionUIDs)
            ?? VersionElement.elements(from: decoder).map { try $0.uid(in: source) }
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        // {"overwrite": {"ability": true}} for a property that would otherwise add to that of the species.
        if container.contains(.replacedProperties) {
            let nestedContainer = try container.nestedContainer(
                keyedBy: DynamicCodingKey.self,
                forKey: .replacedProperties,
            )
            for key in nestedContainer.allKeys {
                guard let property = ReplaceableProperty(rawValue: key.stringValue) else {
                    throw DecodingError.dataCorruptedError(
                        forKey: key,
                        in: nestedContainer,
                        debugDescription: "Unknown replaced property: \(key.stringValue)",
                    )
                }
                if try nestedContainer.decode(Bool.self, forKey: key) {
                    replacedProperties.insert(property)
                }
            }
        }

        // {"resist": null} for a property that takes away what the species gives.
        for property in ReplaceableProperty.allCases {
            if let key = CodingKeys(stringValue: property.rawValue), container.contains(key),
               try container.decodeNil(forKey: key)
            {
                replacedProperties.insert(property)
            }
        }
        copyOf = try container.decodeIfPresent(Identifier.self, forKey: .copyOf)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(name != species.name ? name : nil, forKey: .name)
        try container.encodeIfPresent(!alias.isEmpty ? alias : nil, forKey: .alias)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(!additionalSources.isEmpty ? additionalSources : nil, forKey: .additionalSources)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encodeIfPresent(_edition, forKey: .edition)
        try container.encodeIfPresent(
            !abilityScoreIncreases.isEmpty ? abilityScoreIncreases : nil,
            forKey: .abilityScoreIncreases,
        )
        try container.encodeIfPresent(sizes?.sizes, forKey: .sizes)
        try container.encodeIfPresent(speeds, forKey: .speeds)
        try container.encodeStatEntryIfPresent(
            abilityScoreIncreaseEntry,
            title: "Ability Scores:",
            forKey: .abilityScoreIncreaseEntry,
        )
        try container.encodeStatEntryIfPresent(typeEntry, title: "Creature Type:", forKey: .typeEntry)
        try container.encodeStatEntryIfPresent(sizeEntry, title: "Size:", forKey: .sizeEntry)
        try container.encodeStatEntryIfPresent(speedEntry, title: "Speed:", forKey: .speedEntry)
        let elements = entries.map { TraitElement(entry: $0, replacedName: replacedTraits[$0.name]) }
        try container.encodeIfPresent(!elements.isEmpty ? elements : nil, forKey: .entries)
        try container.encodeIfPresent(senses[.darkvision], forKey: .darkvision)
        try container.encodeIfPresent(senses[.blindsight], forKey: .blindsight)
        try container.encodeIfPresent(!feats.isEmpty ? feats : nil, forKey: .feats)
        try container.encodeIfPresent(!traits.isEmpty ? traits : nil, forKey: .traits)
        try container.encodeIfPresent(soundClip, forKey: .soundClip)
        try container.encodeIfPresent(
            !languageProficiencies.isEmpty ? languageProficiencies : nil,
            forKey: .languageProficiencies,
        )
        try container.encodeIfPresent(
            !skillProficiencies.isEmpty ? skillProficiencies : nil,
            forKey: .skillProficiencies,
        )
        try container.encodeIfPresent(!toolProficiencies.isEmpty ? toolProficiencies : nil, forKey: .toolProficiencies)
        try container.encodeIfPresent(
            !skillToolLanguageProficiencies.isEmpty ? skillToolLanguageProficiencies : nil,
            forKey: .skillToolLanguageProficiencies,
        )
        try container.encodeIfPresent(!expertise.isEmpty ? expertise : nil, forKey: .expertise)
        try container.encodeIfPresent(
            !weaponProficiencies.isEmpty ? weaponProficiencies : nil,
            forKey: .weaponProficiencies,
        )
        try weaponMasteries?.encode(to: encoder)
        try container.encodeIfPresent(
            !armorProficiencies.isEmpty ? armorProficiencies : nil,
            forKey: .armorProficiencies,
        )
        try container.encodeIfPresent(isLegacy ? true : nil, forKey: .isLegacy)
        try container.encodeIfPresent(lineage, forKey: .lineage)
        try container.encodeIfPresent(heightAndWeight, forKey: .heightAndWeight)
        try container.encodeIfPresent(
            !startingEquipment.isEmpty ? startingEquipment : nil,
            forKey: .startingEquipment,
        )
        try container.encodeIfPresent(!additionalSpells.isEmpty ? additionalSpells : nil, forKey: .additionalSpells)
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
        try container.encodeIfPresent(types?.types, forKey: .types)
        try container.encodeIfPresent(!typeTags.isEmpty ? typeTags : nil, forKey: .typeTags)
        try container.encodeIfPresent(age, forKey: .age)
        try container.encodeIfPresent(hasFluff ? true : nil, forKey: .hasFluff)
        try container.encodeIfPresent(hasFluffImages ? true : nil, forKey: .hasFluffImages)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
        try container.encode(species.name, forKey: .speciesName)
        try container.encode(species.source, forKey: .speciesSource)
        var overwrites: [String: Bool] = [:]
        for property in replacedProperties {
            if !hasValue(for: property), let key = CodingKeys(stringValue: property.rawValue) {
                try container.encodeNil(forKey: key)
            } else {
                overwrites[property.rawValue] = true
            }
        }
        try container.encodeIfPresent(!overwrites.isEmpty ? overwrites : nil, forKey: .replacedProperties)
        try container.encodeIfPresent(copyOf, forKey: .copyOf)
        try container.encodeIfPresent(!versions.isEmpty ? versions : nil, forKey: .versionUIDs, configuration: .object)
    }
}

private extension Subspecies {
    /// Returns whether the subspecies has a value of its own for a property.
    /// - Parameter property: Property to look at.
    /// - Returns: `false` when the property takes away what the species gives.
    func hasValue(for property: ReplaceableProperty) -> Bool {
        switch property {
        case .abilityScoreIncreases: !abilityScoreIncreases.isEmpty
        case .additionalSpells: !additionalSpells.isEmpty
        case .conditionImmunities: !conditionImmunities.isEmpty
        case .damageImmunities: !damageImmunities.isEmpty
        case .damageResistances: !damageResistances.isEmpty
        case .damageVulnerabilities: !damageVulnerabilities.isEmpty
        case .heightAndWeight: heightAndWeight != nil
        case .languageProficiencies: !languageProficiencies.isEmpty
        case .skillProficiencies: !skillProficiencies.isEmpty
        case .traits: !traits.isEmpty
        }
    }
}

/// Entry of a subspecies, with the name of the trait of the species that it replaces.
private struct TraitElement {
    /// The entry.
    let entry: Entry

    /// Name of the trait that the entry replaces, or `nil` when it is an addition.
    let replacedName: String?
}

extension TraitElement: Codable {
    enum CodingKeys: String, CodingKey {
        case data
    }

    enum DataCodingKeys: String, CodingKey {
        case replacedName = "overwrite"
    }

    init(from decoder: any Decoder) throws {
        // {"type": "entries", "name": "Fleet of Foot", "entries": [...], "data": {"overwrite": "Elf Culture"}}
        entry = try Entry(from: decoder)
        if let container = try? decoder.container(keyedBy: CodingKeys.self), container.contains(.data) {
            replacedName = try container.nestedContainer(keyedBy: DataCodingKeys.self, forKey: .data)
                .decodeIfPresent(String.self, forKey: .replacedName)
        } else {
            replacedName = nil
        }
    }

    func encode(to encoder: any Encoder) throws {
        try entry.encode(to: encoder)
        if let replacedName {
            var container = encoder.container(keyedBy: CodingKeys.self)
            var dataContainer = container.nestedContainer(keyedBy: DataCodingKeys.self, forKey: .data)
            try dataContainer.encode(replacedName, forKey: .replacedName)
        }
    }
}
