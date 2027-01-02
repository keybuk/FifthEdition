//
//  Species+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Species: Codable {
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
        case copy = "_copy"

        // Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
        case versionUIDs = "_versionUIDs"
        case versionOf = "_versionOf"
        case subspecies = "_subspecies"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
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
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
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
        lineage = try container.decodeIfPresent(Lineage.self, forKey: .lineage)
        heightAndWeight = try container.decodeIfPresent(HeightAndWeight.self, forKey: .heightAndWeight)
        startingEquipment = try container.decodeIfPresent([StartingEquipment].self, forKey: .startingEquipment) ?? []
        additionalSpells = try container.decodeIfPresent([AdditionalSpells].self, forKey: .additionalSpells) ?? []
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
        if let types = try container.decodeIfPresent(Set<CreatureType>.self, forKey: .types) {
            self.types = CreatureTypes(types)
        }
        typeTags = try container.decodeIfPresent(Set<Tag>.self, forKey: .typeTags) ?? []
        age = try container.decodeIfPresent(Age.self, forKey: .age)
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
        subspecies = try container.decodeIfPresent(Subspecies.Identifier.self, forKey: .subspecies)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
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
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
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
        try container.encodeIfPresent(copyOf, forKey: .copyOf, configuration: .object)
        try container.encodeIfPresent(!versions.isEmpty ? versions : nil, forKey: .versionUIDs, configuration: .object)
        try container.encodeIfPresent(versionOf, forKey: .versionOf, configuration: .object)
        try container.encodeIfPresent(subspecies, forKey: .subspecies)
    }
}

extension Species.Age: Codable {
    enum CodingKeys: String, CodingKey {
        case mature
        case maximum = "max"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        mature = try container.decodeIfPresent(Int.self, forKey: .mature)
        maximum = try container.decodeIfPresent(Int.self, forKey: .maximum)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(mature, forKey: .mature)
        try container.encodeIfPresent(maximum, forKey: .maximum)
    }
}

extension Species.HeightAndWeight: Codable {
    enum CodingKeys: String, CodingKey {
        case baseHeight
        case heightModifier = "heightMod"
        case baseWeight
        case weightModifier = "weightMod"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        baseHeight = try container.decode(Int.self, forKey: .baseHeight)
        heightModifier = try container.decode(Dice.self, forKey: .heightModifier)
        baseWeight = try container.decode(Int.self, forKey: .baseWeight)
        weightModifier = try container.decodeIfPresent(Dice.self, forKey: .weightModifier)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(baseHeight, forKey: .baseHeight)
        try container.encode(heightModifier, forKey: .heightModifier)
        try container.encode(baseWeight, forKey: .baseWeight)
        try container.encodeIfPresent(weightModifier, forKey: .weightModifier)
    }
}

extension Species.Lineage: Codable {
    public init(from decoder: any Decoder) throws {
        // Value is the name of the rules, or true.
        let container = try decoder.singleValueContainer()
        if (try? container.decode(Bool.self)) == true {
            self = .complete
            return
        }

        let name = try container.decode(String.self)
        self = switch name {
        case "UA1": .playtest
        case "VRGR": .ravenloft
        default:
            throw DecodingError.dataCorruptedError(in: container, debugDescription: "Unknown lineage: \(name)")
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .complete: try container.encode(true)
        case .playtest: try container.encode("UA1")
        case .ravenloft: try container.encode("VRGR")
        }
    }
}
