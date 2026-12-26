//
//  MagicVariant+Item.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension MagicVariant {
    /// The magic as an item of its own, as the books list it.
    ///
    /// ```swift
    /// let variant = MagicVariant(namePrefix: "+1 ", inherited: Item(name: "+1 Weapon", bonuses: [.weapons: 1], ...),
    /// ...)
    /// variant.item.name
    /// // "+1 Weapon"
    /// ```
    var item: Item {
        var item = inherited
        if let type {
            item.classification = item.classification ?? .init()
            item.classification?.type = type
        }
        if !addedProperties.isEmpty {
            item.properties = item.properties ?? .init()
            item.properties?.values.formUnion(addedProperties)
        }
        item.entries = entries.isEmpty ? inheritedEntries(for: nil) : entries
        return item
    }

    /// Returns whether an item can have the magic.
    ///
    /// The item has to meet one of the ``requirements`` and none of the ``exclusions``. An item of one edition of the
    /// rules can't have magic of the other.
    ///
    /// - Parameter baseItem: Item to check.
    /// - Returns: `true` when the item can have the magic.
    func applies(to baseItem: Item) -> Bool {
        // A bundle such as "Arrows (20)" isn't an item that can have magic; the arrow is.
        guard baseItem.contents.isEmpty else { return false }

        let isEditionMatched = switch (baseItem._edition, inherited._edition) {
        case (.legacy, .legacy), (nil, _), (.modern, .modern), (.modern, nil): true
        case (.legacy, _), (.modern, .legacy): false
        }
        return isEditionMatched
            && requirements.contains { $0.isMet(by: baseItem) }
            && !exclusions.contains { $0.isMet(by: baseItem) }
    }

    /// Returns the item that a mundane one becomes with the magic.
    ///
    /// ```swift
    /// let longsword = Item(name: "Longsword", ...)
    /// let variant = MagicVariant(namePrefix: "+1 ", inherited: Item(name: "+1 Weapon", bonuses: [.weapons: 1], ...),
    /// ...)
    /// let magicSword = variant.item(from: longsword)
    /// // magicSword?.name is "+1 Longsword"
    /// // magicSword?.bonuses is [.weapons: 1]
    /// ```
    ///
    /// Where and how the item was published is that of the variant, and its text is that of the variant followed by its
    /// own.
    ///
    /// - Parameter baseItem: Item that gets the magic, such as one of ``BaseItems/items``.
    /// - Returns: The item, or `nil` when `baseItem` can't have the magic.
    func item(from baseItem: Item) -> Item? {
        guard applies(to: baseItem) else { return nil }

        var item = baseItem
        item.name = name(for: baseItem)
        item.alias = inherited.alias
        item.source = inherited.source
        item.page = inherited.page
        item.srd = inherited.srd
        item.srd52 = inherited.srd52
        item.basicRules = inherited.basicRules
        item.basicRules2024 = inherited.basicRules2024
        item.isLegacy = inherited.isLegacy
        item.otherSources = inherited.otherSources
        item.additionalSources = inherited.additionalSources
        item.referenceSources = inherited.referenceSources
        item.reprintedAs = inherited.reprintedAs
        item._edition = baseItem._edition ?? inherited._edition
        item.copyOf = nil
        item.hasFluff = inherited.hasFluff
        item.hasFluffImages = inherited.hasFluffImages

        item.rarity = inherited.rarity ?? item.rarity
        item.tier = inherited.tier ?? item.tier
        item.isCursed = item.isCursed || inherited.isCursed
        item.isSentient = item.isSentient || inherited.isSentient

        var classification = item.classification ?? .init()
        classification.baseItem = baseItem.uid
        classification.type = inherited.classification?.type ?? classification.type
        classification.kinds.formUnion(inherited.classification?.kinds ?? [])
        item.classification = classification

        // The books don't give the price of magic by that of the item it is on, except where the magic says so.
        item.cost = if let costChange, case let .copper(copper) = baseItem.cost {
            .copper(costChange.applied(to: copper))
        } else {
            nil
        }
        item.costRarity = inherited.costRarity
        if let weightChange, case let .pounds(pounds, note: note) = baseItem.weight {
            item.weight = .pounds(weightChange.applied(to: pounds), note: note)
        }

        if removesStealthDisadvantage { item.armor?.hasStealthDisadvantage = false }
        if removesStrengthRequirement { item.armor?.strength = nil }
        if !addedProperties.isEmpty {
            item.properties = item.properties ?? .init()
            item.properties?.values.formUnion(addedProperties)
        }

        item.attunement = inherited.attunement ?? item.attunement
        item.charges = inherited.charges ?? item.charges
        item.bonuses.merge(inherited.bonuses) { _, bonus in bonus }
        item.abilityScores = inherited.abilityScores ?? item.abilityScores
        item.speedChanges = inherited.speedChanges ?? item.speedChanges
        item.attachedSpells = inherited.attachedSpells ?? item.attachedSpells
        item.spellScrollLevel = inherited.spellScrollLevel ?? item.spellScrollLevel
        item.lights = inherited.lights.isEmpty ? item.lights : inherited.lights
        item.conditionImmunities.formUnion(inherited.conditionImmunities)

        // An item that becomes immune to a type of damage no longer has resistance to it as well.
        item.damageResistances = item.damageResistances
            .subtracting(inherited.damageImmunities)
            .subtracting(inherited.damageVulnerabilities)
            .union(inherited.damageResistances)
        item.damageImmunities = item.damageImmunities
            .subtracting(inherited.damageResistances)
            .subtracting(inherited.damageVulnerabilities)
            .union(inherited.damageImmunities)
        item.damageVulnerabilities = item.damageVulnerabilities
            .subtracting(inherited.damageResistances)
            .subtracting(inherited.damageImmunities)
            .union(inherited.damageVulnerabilities)

        item.entries = inheritedEntries(for: baseItem) + item.entries
        item.hasReferences = item.hasReferences || inherited.hasReferences
        item.classFeatures.formUnion(inherited.classFeatures)
        item.givesLanguage = item.givesLanguage || inherited.givesLanguage
        item.givesProficiency = item.givesProficiency || inherited.givesProficiency
        item.lootTables = inherited.lootTables
        item.traits.formUnion(inherited.traits)
        item.customProperties = inherited.customProperties.isEmpty ? item.customProperties : inherited.customProperties
        return item
    }
}

private extension MagicVariant {
    /// Returns the text that an item gets, with the values of the item filled in.
    /// - Parameter baseItem: Item that gets the magic, or `nil` to fill in only the values of the magic itself.
    /// - Returns: The filled-in text.
    func inheritedEntries(for baseItem: Item?) -> [Entry] {
        // {=bonusWeapon}
        var values = inherited.bonuses.reduce(into: [:]) { values, element in
            values["{=\(element.key.rawValue)}"] = element.value < 0 ? "\(element.value)" : "+\(element.value)"
        }

        if let baseItem {
            // {=baseName/a} {=baseName/l} is "an arrow", and {=baseName/at} begins a sentence with "An".
            //
            // Capitalization of English game term not localized.
            let name = baseItem.name.lowercased()
            let hasLeadingVowel = name.first.map { "aeiou".contains($0) } ?? false
            values["{=baseName}"] = baseItem.name
            values["{=baseName/l}"] = name
            values["{=baseName/a}"] = hasLeadingVowel ? "an" : "a"
            values["{=baseName/at}"] = hasLeadingVowel ? "An" : "A"
            // {=dmgType}
            values["{=dmgType}"] = baseItem.damage?.type.map { $0.formatted(.damage(case: .lowercased)) }
        }

        return values.reduce(inherited.entries) { entries, element in
            entries.map { $0.replacing(element.key, with: element.value) }
        }
    }

    /// Returns the name of an item with the magic.
    /// - Parameter baseItem: Item that gets the magic.
    /// - Returns: The name.
    func name(for baseItem: Item) -> String {
        // Take text out first, so that "Plate Armor" becomes "Plate Barding".
        let name = if let nameRemoved {
            baseItem.name.replacing(nameRemoved, with: "")
        } else {
            baseItem.name
        }
        return (namePrefix ?? "") + name + (nameSuffix ?? "")
    }
}
