//
//  CharacterClass+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension CharacterClass: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case alias
        case source
        case otherSources
        case referenceSources
        case edition
        case hasReprint = "isReprinted"
        case reprintedAs
        case reskinOf
        case subclassesFrom = "includeSubclassesFrom"
        case classGroups = "classGroup"
        case isSidekick
        case isHero
        case hitDie = "hd"
        case savingThrows = "proficiency"
        case tableGroups = "classTableGroups"
        case startingProficiencies
        case startingEquipment
        case requirements
        case primaryAbility
        case multiclassing
        case casterProgression
        case spellcastingAbility
        case cantripsKnown = "cantripProgression"
        case preparedSpellsFormula = "preparedSpells"
        case preparedSpells = "preparedSpellsProgression"
        case preparedSpellsChange
        case spellsKnown = "spellsKnownProgression"
        case fixedSpellsKnown = "spellsKnownProgressionFixed"
        case canFixedSpellsBeLowerLevel = "spellsKnownProgressionFixedAllowLowerLevel"
        case fixedSpellsKnownByLevel = "spellsKnownProgressionFixedByLevel"
        case optionalFeatures = "optionalfeatureProgression"
        case feats = "featProgression"
        case hasWeaponMasteries = "itemMasteries"
        case weaponMasteries = "itemMasteriesProgression"
        case features = "classFeatures"
        case subclassTitle
        case page
        // TODO: fluff.
        case additionalSpells
        case versions = "_versions"
        case hasFluff
        case hasFluffImages
        case srd
        case srd52
        case basicRules
        case basicRules2024
        case copy = "_copy"

        // Used by homebrew.
        case spellList = "classSpells"
        case otherRequirements = "requirementsSpecial"

        // Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
        case versionUIDs = "_versionUIDs"
        case versionOf = "_versionOf"
    }

    enum HitDieCodingKeys: String, CodingKey {
        case number
        case faces
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        alias = try container.decodeIfPresent(Set<String>.self, forKey: .alias) ?? []
        source = try container.decode(String.self, forKey: .source)
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
        hasReprint = try container.decodeIfPresent(Bool.self, forKey: .hasReprint) ?? false
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        reskinOf = try container.decodeIfPresent(
            [UID].self,
            forKey: .reskinOf,
            configuration: .defaultSource("PHB"),
        ) ?? []
        subclassesFrom = try container.decodeIfPresent(
            Set<UID>.self,
            forKey: .subclassesFrom,
            configuration: .defaultSource("PHB"),
        ) ?? []
        classGroups = try container.decodeIfPresent(Set<Prerequisite.ClassGroup>.self, forKey: .classGroups) ?? []
        isSidekick = try container.decodeIfPresent(Bool.self, forKey: .isSidekick) ?? false
        isHero = try container.decodeIfPresent(Bool.self, forKey: .isHero) ?? false

        // {"number": 1, "faces": 12}
        if container.contains(.hitDie) {
            let hitDieContainer = try container.nestedContainer(keyedBy: HitDieCodingKeys.self, forKey: .hitDie)
            let number = try hitDieContainer.decode(Int.self, forKey: .number)
            let faces = try hitDieContainer.decode(Int.self, forKey: .faces)
            guard number == 1, let hitDie = Die(sides: faces) else {
                throw DecodingError.dataCorruptedError(
                    forKey: .hitDie,
                    in: container,
                    debugDescription: "Hit die is not a single die: \(number)d\(faces)",
                )
            }
            self.hitDie = hitDie
        }

        savingThrows = try container.decodeIfPresent(
            Set<Ability>.self,
            forKey: .savingThrows,
            configuration: .abbreviated,
        ) ?? []

        tableGroups = try container.decodeIfPresent([ClassTableGroup].self, forKey: .tableGroups) ?? []
        startingProficiencies = try container.decodeIfPresent(
            StartingProficiencies.self,
            forKey: .startingProficiencies,
        )
        startingEquipment = try container.decodeIfPresent(Equipment.self, forKey: .startingEquipment)
        requirements = try container.decodeIfPresent(Requirements.self, forKey: .requirements)

        // [{"dex": true, "wis": true}] for both, or [{"str": true}, {"dex": true}] for either.
        let primaryAbility = try container.decodeIfPresent([[Ability: Bool]].self, forKey: .primaryAbility) ?? []
        self.primaryAbility = primaryAbility.map { abilities in Set(abilities.filter(\.value).keys) }
        multiclassing = try container.decodeIfPresent(Multiclassing.self, forKey: .multiclassing)
        spellcasting = try decoder.decodeValue(Spellcasting.self, unless: Spellcasting())
        optionalFeatures = try container.decodeIfPresent(
            [FeatureProgression<OptionalFeatureType>].self,
            forKey: .optionalFeatures,
        ) ?? []
        feats = try container.decodeIfPresent([FeatureProgression<FeatCategory>].self, forKey: .feats) ?? []
        weaponMasteries = try container.decodeIfPresent([Int: Int].self, forKey: .weaponMasteries) ?? [:]

        // True, for every weapon that the class gives proficiency with.
        if try container.decodeIfPresent(Bool.self, forKey: .hasWeaponMasteries) == true, weaponMasteries.isEmpty {
            throw DecodingError.dataCorruptedError(
                forKey: .hasWeaponMasteries,
                in: container,
                debugDescription: "Weapon masteries without the number of them",
            )
        }
        features = try container.decodeIfPresent([Feature].self, forKey: .features) ?? []
        subclassTitle = try container.decodeIfPresent(String.self, forKey: .subclassTitle)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        additionalSpells = try container.decodeIfPresent([AdditionalSpells].self, forKey: .additionalSpells) ?? []
        versions = try container.decodeIfPresent([UID].self, forKey: .versionUIDs)
            ?? VersionElement.elements(from: decoder).map { try $0.uid(in: source) }
        hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
        hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages) ?? false
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        spellList = try container.decodeIfPresent(Set<SpellListItem>.self, forKey: .spellList) ?? []
        otherRequirements = try container.decodeIfPresent(String.self, forKey: .otherRequirements)
        copyOf = try container.decodeIfPresent(UID.self, forKey: .copyOf)
        versionOf = try container.decodeIfPresent(UID.self, forKey: .versionOf)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(!alias.isEmpty ? alias : nil, forKey: .alias)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(_edition, forKey: .edition)
        try container.encodeIfPresent(hasReprint ? true : nil, forKey: .hasReprint)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encodeIfPresent(!reskinOf.isEmpty ? reskinOf : nil, forKey: .reskinOf)
        try container.encodeIfPresent(!subclassesFrom.isEmpty ? subclassesFrom : nil, forKey: .subclassesFrom)
        try container.encodeIfPresent(!classGroups.isEmpty ? classGroups : nil, forKey: .classGroups)
        try container.encodeIfPresent(isSidekick ? true : nil, forKey: .isSidekick)
        try container.encodeIfPresent(isHero ? true : nil, forKey: .isHero)
        if let hitDie {
            var hitDieContainer = container.nestedContainer(keyedBy: HitDieCodingKeys.self, forKey: .hitDie)
            try hitDieContainer.encode(1, forKey: .number)
            try hitDieContainer.encode(hitDie.sides, forKey: .faces)
        }
        try container.encodeIfPresent(
            !savingThrows.isEmpty ? savingThrows : nil,
            forKey: .savingThrows,
            configuration: .abbreviated,
        )
        try container.encodeIfPresent(!tableGroups.isEmpty ? tableGroups : nil, forKey: .tableGroups)
        try container.encodeIfPresent(startingProficiencies, forKey: .startingProficiencies)
        try container.encodeIfPresent(startingEquipment, forKey: .startingEquipment)
        try container.encodeIfPresent(requirements, forKey: .requirements)
        if !primaryAbility.isEmpty {
            let primaryAbility = primaryAbility.map { abilities in
                Dictionary(uniqueKeysWithValues: abilities.map { ($0, true) })
            }
            try container.encode(primaryAbility, forKey: .primaryAbility)
        }
        try container.encodeIfPresent(multiclassing, forKey: .multiclassing)
        try spellcasting?.encode(to: encoder)
        try container.encodeIfPresent(!optionalFeatures.isEmpty ? optionalFeatures : nil, forKey: .optionalFeatures)
        try container.encodeIfPresent(!feats.isEmpty ? feats : nil, forKey: .feats)
        if !weaponMasteries.isEmpty {
            try container.encode(true, forKey: .hasWeaponMasteries)
            try container.encode(weaponMasteries, forKey: .weaponMasteries)
        }
        try container.encodeIfPresent(!features.isEmpty ? features : nil, forKey: .features)
        try container.encodeIfPresent(subclassTitle, forKey: .subclassTitle)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(!additionalSpells.isEmpty ? additionalSpells : nil, forKey: .additionalSpells)
        try container.encodeIfPresent(hasFluff ? true : nil, forKey: .hasFluff)
        try container.encodeIfPresent(hasFluffImages ? true : nil, forKey: .hasFluffImages)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
        try container.encodeIfPresent(!spellList.isEmpty ? spellList : nil, forKey: .spellList)
        try container.encodeIfPresent(otherRequirements, forKey: .otherRequirements)
        try container.encodeIfPresent(copyOf, forKey: .copyOf, configuration: .object)
        try container.encodeIfPresent(!versions.isEmpty ? versions : nil, forKey: .versionUIDs, configuration: .object)
        try container.encodeIfPresent(versionOf, forKey: .versionOf, configuration: .object)
    }
}
