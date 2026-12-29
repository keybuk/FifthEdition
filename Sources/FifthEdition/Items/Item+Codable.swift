//
//  Item+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Item: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case alias
        case groups = "group"
        case edition
        case rarity
        case source
        case otherSources
        case referenceSources
        case additionalSources
        case isLegacy = "legacy"
        case page
        case reprintedAs
        case type
        case alternativeType = "typeAlt"
        case baseItem
        case weaponCategory
        case age
        case poisonTypes
        case ammunition = "ammo"
        case armor
        case arrow
        case axe
        case blowgunNeedle = "needleBlowgun"
        case bolt
        case bow
        case club
        case crossbow
        case dagger
        case energyCell = "cellEnergy"
        case firearm
        case firearmBullet = "bulletFirearm"
        case glaive
        case halberd
        case hammer
        case lance
        case mace
        case net
        case poison
        case polearm
        case rapier
        case slingBullet = "bulletSling"
        case spear
        case staff
        case sword
        case tattoo
        case weapon
        case whip
        case wondrous
        case armorClass = "ac"
        case dexterityMaximum = "dexterityMax"
        case strength
        case stealth
        case damageRoll = "dmg1"
        case damageType = "dmgType"
        case propertyValues = "property"
        case versatileDamage = "dmg2"
        case range
        case reload
        case ammunitionType = "ammoType"
        case masteries = "mastery"
        case speed
        case carryingCapacity
        case crew
        case crewMinimum = "crewMin"
        case crewMaximum = "crewMax"
        case vehicleArmorClass = "vehAc"
        case vehicleHitPoints = "vehHp"
        case damageThreshold = "vehDmgThresh"
        case milesPerHour = "vehSpeed"
        case passengers = "capPassenger"
        case cargo = "capCargo"
        case travelCost
        case shippingCost
        case cost = "value"
        case costMultiplier = "valueMult"
        case costRarity = "valueRarity"
        case weight
        case weightMultiplier = "weightMult"
        case weightNote
        case attunement = "reqAttune"
        case attuners = "reqAttuneTags"
        case alternativeAttunement = "reqAttuneAlt"
        case alternativeAttuners = "reqAttuneAltTags"
        case isCursed = "curse"
        case damageVulnerabilities = "vulnerable"
        case damageResistances = "resist"
        case damageImmunities = "immune"
        case conditionImmunities = "conditionImmune"
        case primaryDetail = "detail1"
        case secondaryDetail = "detail2"
        case focusType = "scfType"
        case focus
        case criticalThreshold = "critThreshold"
        case tier
        case isSentient = "sentient"
        case reach
        case chargesMaximum = "charges"
        case recharge
        case rechargeAmount
        case optionalFeatures = "optionalfeatures"
        case classFeatures
        case attachedSpells
        case spellScrollLevel
        case abilityScores = "ability"
        case bonusAbilityChecks = "bonusAbilityCheck"
        case bonusArmorClass = "bonusAc"
        case bonusConcentration = "bonusSavingThrowConcentration"
        case bonusProficiency = "bonusProficiencyBonus"
        case bonusSavingThrows = "bonusSavingThrow"
        case bonusSpellAttacks = "bonusSpellAttack"
        case bonusSpellDamage
        case bonusSpellSaveDC = "bonusSpellSaveDc"
        case bonusWeaponAttacks = "bonusWeaponAttack"
        case bonusWeaponCriticalDamage = "bonusWeaponCritDamage"
        case bonusWeaponDamage
        case bonusWeapons = "bonusWeapon"
        case speedChanges = "modifySpeed"
        case lights = "light"
        case capacity = "containerCapacity"
        case dimensions = "barDimensions"
        case contents = "packContents"
        case isSoldWhole = "atomicPackContents"
        case items
        case hidesItems = "itemsHidden"
        case givesProficiency = "grantsProficiency"
        case givesLanguage = "grantsLanguage"
        case seeAlsoDecks = "seeAlsoDeck"
        case seeAlsoVehicles = "seeAlsoVehicle"
        case traits = "miscTags"
        case lootTables
        case entries
        case additionalEntries
        case hasReferences = "hasRefs"
        case hasFluff
        case hasFluffImages
        case customProperties
        case srd
        case srd52
        case basicRules
        case basicRules2024
        case copy = "_copy"

        /// Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
        case magicVariant = "_magicVariant"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        try self.init(from: decoder, name: container.decode(String.self, forKey: .name))
    }

    /// Decodes an item whose name is held elsewhere.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - name: Name of the item.
    /// - Throws: `DecodingError` when the data is not valid.
    init(from decoder: any Decoder, name: String) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = name
        alias = try container.decodeIfPresent(Set<String>.self, forKey: .alias) ?? []
        groups = try container.decodeIfPresent(Set<String>.self, forKey: .groups) ?? []
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
        rarity = try container.decodeIfPresent(Rarity.self, forKey: .rarity)
        source = try container.decode(String.self, forKey: .source)
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        additionalSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .additionalSources) ?? []
        isLegacy = try container.decodeIfPresent(Bool.self, forKey: .isLegacy) ?? false
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        classification = try decoder.decodeValue(Classification.self, unless: Classification())
        armor = try container.contains(.armorClass) ? Armor(from: decoder) : nil
        damage = try decoder.decodeValue(WeaponDamage.self, unless: WeaponDamage())
        properties = try decoder.decodeValue(Properties.self, unless: Properties())
        masteries = try container.decodeIfPresent(Set<Sourced<ItemMastery>>.self, forKey: .masteries) ?? []
        transport = try decoder.decodeValue(Transport.self, unless: Transport())
        cost = if let copper = try container.decodeIfPresent(Double.self, forKey: .cost) {
            .copper(copper)
        } else if let multiplier = try container.decodeIfPresent(Double.self, forKey: .costMultiplier) {
            .multiple(multiplier)
        } else {
            nil
        }
        costRarity = try container.decodeIfPresent(Rarity.self, forKey: .costRarity)
        weight = if let pounds = try container.decodeIfPresent(Double.self, forKey: .weight) {
            try .pounds(pounds, note: container.decodeIfPresent(String.self, forKey: .weightNote))
        } else if let multiplier = try container.decodeIfPresent(Double.self, forKey: .weightMultiplier) {
            .multiple(multiplier)
        } else {
            nil
        }
        // An item that says it needs no attunement is the same as one that says nothing.
        if let isRequired = try? container.decodeIfPresent(Bool.self, forKey: .attunement), !isRequired {
            attunement = nil
        } else if container.contains(.attunement) {
            attunement = try Attunement(from: decoder)
        }
        isCursed = try container.decodeIfPresent(Bool.self, forKey: .isCursed) ?? false
        damageVulnerabilities = try container.decodeIfPresent(
            Set<Susceptible>.self,
            forKey: .damageVulnerabilities,
            configuration: .damageVulnerability,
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
        conditionImmunities = try container.decodeIfPresent(
            Set<Susceptible>.self,
            forKey: .conditionImmunities,
            configuration: .conditionImmunity,
        ) ?? []
        primaryDetail = try container.decodeIfPresent(String.self, forKey: .primaryDetail)
        secondaryDetail = try container.decodeIfPresent(String.self, forKey: .secondaryDetail)
        focusType = try container.decodeIfPresent(FocusType.self, forKey: .focusType)
        focus = try container.decodeIfPresent(Focus.self, forKey: .focus)
        criticalThreshold = try container.decodeIfPresent(Int.self, forKey: .criticalThreshold)
        tier = try container.decodeIfPresent(Tier.self, forKey: .tier)
        isSentient = try container.decodeIfPresent(Bool.self, forKey: .isSentient) ?? false
        reach = try container.decodeIfPresent(Int.self, forKey: .reach)
        charges = try decoder.decodeValue(Charges.self, unless: Charges())
        optionalFeatures = try container.decodeIfPresent(
            Set<UID>.self,
            forKey: .optionalFeatures,
            configuration: .defaultSource("PHB"),
        ) ?? []
        classFeatures = try container
            .decodeIfPresent(Set<ClassFeature.Identifier>.self, forKey: .classFeatures) ?? []
        attachedSpells = try container.decodeIfPresent(AttachedSpells.self, forKey: .attachedSpells)
        spellScrollLevel = try container.decodeIfPresent(Int.self, forKey: .spellScrollLevel)
        abilityScores = try container.decodeIfPresent(AbilityScores.self, forKey: .abilityScores)

        let bonusContainer = try decoder.container(keyedBy: DynamicCodingKey.self)
        bonuses = try Bonus.allCases.reduce(into: [:]) { bonuses, bonus in
            // "+1"
            let key = DynamicCodingKey(bonus.rawValue)
            guard let string = try bonusContainer.decodeIfPresent(String.self, forKey: key) else { return }
            guard let value = Int(string) else {
                throw DecodingError.dataCorruptedError(
                    forKey: key,
                    in: bonusContainer,
                    debugDescription: "Bonus is not a number: \(string)",
                )
            }
            bonuses[bonus] = value
        }
        speedChanges = try container.decodeIfPresent(SpeedChanges.self, forKey: .speedChanges)
        lights = try container.decodeIfPresent([Light].self, forKey: .lights) ?? []
        capacity = try container.decodeIfPresent(Capacity.self, forKey: .capacity)
        dimensions = try container.decodeIfPresent(Dimensions.self, forKey: .dimensions)
        contents = try container.decodeIfPresent([Content].self, forKey: .contents) ?? []
        isSoldWhole = try container.decodeIfPresent(Bool.self, forKey: .isSoldWhole) ?? false
        items = try container.decodeIfPresent([UID].self, forKey: .items, configuration: .defaultSource("DMG")) ?? []
        hidesItems = try container.decodeIfPresent(Bool.self, forKey: .hidesItems) ?? false
        givesProficiency = try container.decodeIfPresent(Bool.self, forKey: .givesProficiency) ?? false
        givesLanguage = try container.decodeIfPresent(Bool.self, forKey: .givesLanguage) ?? false
        seeAlsoDecks = try container.decodeIfPresent(
            Set<UID>.self,
            forKey: .seeAlsoDecks,
            configuration: .defaultSource("DMG"),
        ) ?? []
        seeAlsoVehicles = try container.decodeIfPresent(
            Set<UID>.self,
            forKey: .seeAlsoVehicles,
            configuration: .defaultSource("DMG"),
        ) ?? []
        traits = try container.decodeIfPresent(Set<Trait>.self, forKey: .traits, configuration: .tag) ?? []
        lootTables = try container.decodeIfPresent(
            Set<UID>.self,
            forKey: .lootTables,
            configuration: .defaultSource("DMG"),
        ) ?? []
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        additionalEntries = try container.decodeIfPresent([Entry].self, forKey: .additionalEntries) ?? []
        hasReferences = try container.decodeIfPresent(Bool.self, forKey: .hasReferences) ?? false
        hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
        hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages) ?? false
        customProperties = try container.decodeIfPresent(
            [String: CustomProperty].self,
            forKey: .customProperties,
        ) ?? [:]
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        copyOf = try container.decodeIfPresent(UID.self, forKey: .copyOf)
        magicVariant = try container.decodeIfPresent(UID.self, forKey: .magicVariant)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try encodeProperties(to: encoder)
        try container.encodeIfPresent(copyOf, forKey: .copyOf, configuration: .object)
        try container.encodeIfPresent(magicVariant, forKey: .magicVariant, configuration: .object)
    }

    /// Encodes everything but the name of the item.
    /// - Parameter encoder: Encoder to write data to.
    /// - Throws: `EncodingError` when a value can't be encoded.
    func encodeProperties(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(!alias.isEmpty ? alias : nil, forKey: .alias)
        try container.encodeIfPresent(!groups.isEmpty ? groups : nil, forKey: .groups)
        try container.encodeIfPresent(_edition, forKey: .edition)
        try container.encodeIfPresent(rarity, forKey: .rarity)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(!additionalSources.isEmpty ? additionalSources : nil, forKey: .additionalSources)
        try container.encodeIfPresent(isLegacy ? true : nil, forKey: .isLegacy)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try classification?.encode(to: encoder)
        if let armor {
            try armor.encode(to: encoder)

            // Barding has a type of its own, which doesn't say how heavy the armor is.
            let typeCategory = classification?.type.flatMap { ArmorCategory($0.value) }
            if armor.category != typeCategory {
                var armorContainer = encoder.container(keyedBy: Armor.CodingKeys.self)
                try armorContainer.encodeIfPresent(armor.category, forKey: .category)
            }
        }
        try damage?.encode(to: encoder)
        try properties?.encode(to: encoder)
        try container.encodeIfPresent(!masteries.isEmpty ? masteries : nil, forKey: .masteries)
        try transport?.encode(to: encoder)
        switch cost {
        case let .copper(copper): try container.encode(copper, forKey: .cost)
        case let .multiple(multiplier): try container.encode(multiplier, forKey: .costMultiplier)
        case nil: break
        }
        try container.encodeIfPresent(costRarity, forKey: .costRarity)
        switch weight {
        case let .pounds(pounds, note: note):
            try container.encode(pounds, forKey: .weight)
            try container.encodeIfPresent(note, forKey: .weightNote)
        case let .multiple(multiplier): try container.encode(multiplier, forKey: .weightMultiplier)
        case nil: break
        }
        try attunement?.encode(to: encoder)
        try container.encodeIfPresent(isCursed ? true : nil, forKey: .isCursed)
        try container.encodeIfPresent(
            !damageVulnerabilities.isEmpty ? damageVulnerabilities : nil,
            forKey: .damageVulnerabilities,
            configuration: .damageVulnerability,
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
            !conditionImmunities.isEmpty ? conditionImmunities : nil,
            forKey: .conditionImmunities,
            configuration: .conditionImmunity,
        )
        try container.encodeIfPresent(primaryDetail, forKey: .primaryDetail)
        try container.encodeIfPresent(secondaryDetail, forKey: .secondaryDetail)
        try container.encodeIfPresent(focusType, forKey: .focusType)
        try container.encodeIfPresent(focus, forKey: .focus)
        try container.encodeIfPresent(criticalThreshold, forKey: .criticalThreshold)
        try container.encodeIfPresent(tier, forKey: .tier)
        try container.encodeIfPresent(isSentient ? true : nil, forKey: .isSentient)
        try container.encodeIfPresent(reach, forKey: .reach)
        try charges?.encode(to: encoder)
        try container.encodeIfPresent(!optionalFeatures.isEmpty ? optionalFeatures : nil, forKey: .optionalFeatures)
        try container.encodeIfPresent(!classFeatures.isEmpty ? classFeatures : nil, forKey: .classFeatures)
        try container.encodeIfPresent(attachedSpells, forKey: .attachedSpells)
        try container.encodeIfPresent(spellScrollLevel, forKey: .spellScrollLevel)
        try container.encodeIfPresent(abilityScores, forKey: .abilityScores)

        var bonusContainer = encoder.container(keyedBy: DynamicCodingKey.self)
        for (bonus, value) in bonuses {
            try bonusContainer.encode(value < 0 ? "\(value)" : "+\(value)", forKey: DynamicCodingKey(bonus.rawValue))
        }
        try container.encodeIfPresent(speedChanges, forKey: .speedChanges)
        try container.encodeIfPresent(!lights.isEmpty ? lights : nil, forKey: .lights)
        try container.encodeIfPresent(capacity, forKey: .capacity)
        try container.encodeIfPresent(dimensions, forKey: .dimensions)
        try container.encodeIfPresent(!contents.isEmpty ? contents : nil, forKey: .contents)
        try container.encodeIfPresent(isSoldWhole ? true : nil, forKey: .isSoldWhole)
        try container.encodeIfPresent(!items.isEmpty ? items : nil, forKey: .items)
        try container.encodeIfPresent(hidesItems ? true : nil, forKey: .hidesItems)
        try container.encodeIfPresent(givesProficiency ? true : nil, forKey: .givesProficiency)
        try container.encodeIfPresent(givesLanguage ? true : nil, forKey: .givesLanguage)
        try container.encodeIfPresent(!seeAlsoDecks.isEmpty ? seeAlsoDecks : nil, forKey: .seeAlsoDecks)
        try container.encodeIfPresent(!seeAlsoVehicles.isEmpty ? seeAlsoVehicles : nil, forKey: .seeAlsoVehicles)
        try container.encodeIfPresent(!traits.isEmpty ? traits : nil, forKey: .traits, configuration: .tag)
        try container.encodeIfPresent(!lootTables.isEmpty ? lootTables : nil, forKey: .lootTables)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encodeIfPresent(!additionalEntries.isEmpty ? additionalEntries : nil, forKey: .additionalEntries)
        try container.encodeIfPresent(hasReferences ? true : nil, forKey: .hasReferences)
        try container.encodeIfPresent(hasFluff ? true : nil, forKey: .hasFluff)
        try container.encodeIfPresent(hasFluffImages ? true : nil, forKey: .hasFluffImages)
        try container.encodeIfPresent(!customProperties.isEmpty ? customProperties : nil, forKey: .customProperties)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
    }
}

private extension Decoder {
    /// Decodes a value that is coded with the keys of the item that has it.
    /// - Parameters:
    ///   - type: Type of the value.
    ///   - empty: Value that an item with none of the keys has.
    /// - Returns: The value, or `nil` when the item has none of the keys.
    /// - Throws: `DecodingError` when one of the keys isn't valid.
    func decodeValue<Value: Decodable & Equatable>(_: Value.Type, unless empty: Value) throws -> Value? {
        let value = try Value(from: self)
        return value != empty ? value : nil
    }
}
