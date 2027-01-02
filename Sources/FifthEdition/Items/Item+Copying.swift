//
//  Item+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Item: CopyableContent {
    /// Property that a copy of an item takes from its parent only when ``Copy/preserve`` holds it.
    ///
    /// These describe one printing of an item, and where to find it, which a copy printed somewhere else doesn't take
    /// by default. Cases are in the order of the properties of ``Item``.
    public enum PreservableProperty: String, CaseIterable, Equatable, Hashable, Sendable {
        // These are the keys 5etools requires to be preserved for every type, and those it adds for items.

        /// ``Item/page``.
        case page

        /// ``Item/srd``.
        case srd

        /// ``Item/srd52``.
        case srd52

        /// ``Item/basicRules``.
        case basicRules

        /// ``Item/basicRules2024``.
        case basicRules2024

        /// ``Item/otherSources``.
        case otherSources

        /// ``Item/referenceSources``.
        case referenceSources

        /// ``Item/reprintedAs``.
        case reprintedAs

        /// ``Item/tier``.
        case tier

        /// ``Item/lootTables``.
        case lootTables

        /// ``Item/hasFluff``.
        case hasFluff

        /// ``Item/hasFluffImages``.
        case hasFluffImages
    }
}

extension Item: CopyDecodable {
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
        case .propertyValues:
            let changes: [SetChange<Sourced<ItemProperty>>] = try container.decodeChanges(forKey: key)
            var properties = properties ?? Properties()
            for change in changes {
                try properties.values.apply(change)
            }
            self.properties = properties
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
        case .name, .source, .copy, .copyOf, .isEditionInferred, .magicVariant: break
        case .alias: alias = parent.alias
        case .groups: groups = parent.groups
        case .edition:
            if source == parent.source {
                _edition = parent._edition
                isEditionInferred = parent.isEditionInferred
            }
        case .rarity: rarity = parent.rarity
        case .otherSources: otherSources = parent.otherSources
        case .referenceSources: referenceSources = parent.referenceSources
        case .additionalSources: additionalSources = parent.additionalSources
        case .isLegacy: isLegacy = parent.isLegacy
        case .page: page = parent.page
        case .reprintedAs: reprintedAs = parent.reprintedAs
        case .type: inherit(\.type, of: \.classification, from: parent, empty: Classification())
        case .alternativeType: inherit(\.alternativeType, of: \.classification, from: parent, empty: Classification())
        case .baseItem: inherit(\.baseItem, of: \.classification, from: parent, empty: Classification())
        case .weaponCategory: inherit(\.weaponCategory, of: \.classification, from: parent, empty: Classification())
        case .age: inherit(\.age, of: \.classification, from: parent, empty: Classification())
        case .poisonTypes: inherit(\.poisonTypes, of: \.classification, from: parent, empty: Classification())
        case .ammunition, .armor, .arrow, .axe, .blowgunNeedle, .bolt, .bow, .club, .crossbow, .dagger, .energyCell,
             .firearm, .firearmBullet, .glaive, .halberd, .hammer, .lance, .mace, .net, .poison, .polearm, .rapier,
             .slingBullet, .spear, .staff, .sword, .tattoo, .weapon, .whip, .wondrous:
            if let kind = Kind(rawValue: key.stringValue), parent.classification?.kinds.contains(kind) ?? false {
                var classification = classification ?? Classification()
                classification.kinds.insert(kind)
                self.classification = classification
            }
        case .armorClass: inheritArmor(\.armorClass, from: parent)
        case .dexterityMaximum: inheritArmor(\.dexterity, from: parent)
        case .strength: inheritArmor(\.strength, from: parent)
        case .stealth: inheritArmor(\.hasStealthDisadvantage, from: parent)
        case .armorSpecial: inheritArmor(\.special, from: parent)
        case .damageRoll: inherit(\.roll, of: \.damage, from: parent, empty: WeaponDamage())
        case .damageType: inherit(\.type, of: \.damage, from: parent, empty: WeaponDamage())
        case .propertyValues: inherit(\.values, of: \.properties, from: parent, empty: Properties())
        case .versatileDamage: inherit(\.versatileDamage, of: \.properties, from: parent, empty: Properties())
        case .range: inherit(\.range, of: \.properties, from: parent, empty: Properties())
        case .reload: inherit(\.reload, of: \.properties, from: parent, empty: Properties())
        case .ammunitionType: inherit(\.ammunition, of: \.properties, from: parent, empty: Properties())
        case .masteries: masteries = parent.masteries
        case .speed, .carryingCapacity, .crew, .crewMinimum, .crewMaximum, .vehicleArmorClass, .vehicleHitPoints,
             .damageThreshold, .milesPerHour, .passengers, .cargo, .travelCost, .shippingCost:
            // A copy has either the whole of its own or that of its parent.
            transport = transport ?? parent.transport
        case .cost: cost = parent.cost
        case .costMultiplier: break // Part of ``cost``.
        case .costRarity: costRarity = parent.costRarity
        case .weight: weight = parent.weight
        case .weightMultiplier, .weightNote: break // Part of ``weight``.
        case .attunement: attunement = parent.attunement
        case .attuners, .alternativeAttunement, .alternativeAttuners: break // Part of ``attunement``.
        case .isCursed: isCursed = parent.isCursed
        case .damageVulnerabilities: damageVulnerabilities = parent.damageVulnerabilities
        case .damageResistances: damageResistances = parent.damageResistances
        case .damageImmunities: damageImmunities = parent.damageImmunities
        case .conditionImmunities: conditionImmunities = parent.conditionImmunities
        case .primaryDetail: primaryDetail = parent.primaryDetail
        case .secondaryDetail: secondaryDetail = parent.secondaryDetail
        case .focusType: focusType = parent.focusType
        case .focus: focus = parent.focus
        case .criticalThreshold: criticalThreshold = parent.criticalThreshold
        case .tier: tier = parent.tier
        case .isSentient: isSentient = parent.isSentient
        case .reach: reach = parent.reach
        case .chargesMaximum: inherit(\.maximum, of: \.charges, from: parent, empty: Charges())
        case .recharge: inherit(\.recharge, of: \.charges, from: parent, empty: Charges())
        case .rechargeAmount: inherit(\.rechargeAmount, of: \.charges, from: parent, empty: Charges())
        case .optionalFeatures: optionalFeatures = parent.optionalFeatures
        case .classFeatures: classFeatures = parent.classFeatures
        case .attachedSpells: attachedSpells = parent.attachedSpells
        case .spellScrollLevel: spellScrollLevel = parent.spellScrollLevel
        case .abilityScores: abilityScores = parent.abilityScores
        case .bonusAbilityChecks, .bonusArmorClass, .bonusConcentration, .bonusProficiency, .bonusSavingThrows,
             .bonusSpellAttacks, .bonusSpellDamage, .bonusSpellSaveDC, .bonusWeaponAttacks, .bonusWeaponCriticalDamage,
             .bonusWeaponDamage, .bonusWeapons:
            if let bonus = Bonus(rawValue: key.stringValue) { bonuses[bonus] = parent.bonuses[bonus] }
        case .speedChanges: speedChanges = parent.speedChanges
        case .lights: lights = parent.lights
        case .capacity: capacity = parent.capacity
        case .dimensions: dimensions = parent.dimensions
        case .contents: contents = parent.contents
        case .isSoldWhole: isSoldWhole = parent.isSoldWhole
        case .items: items = parent.items
        case .hidesItems: hidesItems = parent.hidesItems
        case .givesProficiency: givesProficiency = parent.givesProficiency
        case .givesLanguage: givesLanguage = parent.givesLanguage
        case .seeAlsoDecks: seeAlsoDecks = parent.seeAlsoDecks
        case .seeAlsoVehicles: seeAlsoVehicles = parent.seeAlsoVehicles
        case .traits: traits = parent.traits
        case .lootTables: lootTables = parent.lootTables
        case .entries: entries = parent.entries
        case .additionalEntries: additionalEntries = parent.additionalEntries
        case .hasReferences: hasReferences = parent.hasReferences
        case .hasFluff: hasFluff = parent.hasFluff
        case .hasFluffImages: hasFluffImages = parent.hasFluffImages
        case .customProperties: customProperties = parent.customProperties
        case .srd: srd = parent.srd
        case .srd52: srd52 = parent.srd52
        case .basicRules: basicRules = parent.basicRules
        case .basicRules2024: basicRules2024 = parent.basicRules2024
        }
    }
}

private extension Item {
    /// Takes one part of how armor protects its wearer from the content that a copy starts from.
    /// - Parameters:
    ///   - part: Part to take.
    ///   - parent: Content that the copy starts from.
    mutating func inheritArmor(_ part: WritableKeyPath<Armor, some Any>, from parent: Self) {
        guard let parentArmor = parent.armor else { return }

        // The copy may have a type of its own, and barding has one that doesn't say how heavy it is.
        var armor = armor ?? Armor()
        let typeCategory = classification?.type.flatMap { ArmorCategory($0.value) }
        armor.category = armor.category ?? typeCategory ?? parentArmor.category
        armor[keyPath: part] = parentArmor[keyPath: part]
        self.armor = armor
    }
}
