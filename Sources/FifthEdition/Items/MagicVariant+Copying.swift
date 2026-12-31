//
//  MagicVariant+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension MagicVariant: CopyableContent {
    /// Property that a copy of a magic variant takes from its parent only when ``Copy/preserve`` holds it.
    public typealias PreservableProperty = PrintingProperty
}

extension MagicVariant: CopyDecodable {
    /// Decodes only the identifier of the content, whose source is that of the item it makes.
    /// - Parameter decoder: Decoder to read data from.
    /// - Returns: The identifier.
    /// - Throws: `DecodingError` when the name or the source is missing.
    static func decodeIdentifier(from decoder: any Decoder) throws -> UID {
        // {"name": "Mithral Armor", "inherits": {"source": "DMG"}}, or {"name": "Mithral Armor", "source": "DMG"}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let name = try container.decode(String.self, forKey: .name)
        let source = if container.contains(.inherited) {
            try container.nestedContainer(keyedBy: Item.CodingKeys.self, forKey: .inherited)
                .decode(String.self, forKey: .source)
        } else {
            try container.decode(String.self, forKey: .source)
        }
        return UID(name, source: source)
    }

    /// Makes the changes to one property.
    /// - Parameters:
    ///   - key: Key of the property.
    ///   - container: Container that holds the changes, under the key of the property that each is for.
    /// - Throws: `DecodingError` when the changes aren't valid or the property has none, and ``CopyError`` when a
    ///   change can't be made.
    mutating func change(_ key: CodingKeys, from container: KeyedDecodingContainer<CodingKeys>) throws {
        switch key {
        case .inheritedEntries:
            let changes: [ListChange<Entry>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try inherited.entries.apply(change)
            }
        case .inheritedAddedProperties:
            let changes: [SetChange<Sourced<ItemProperty>>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try addedProperties.apply(change)
            }
        case .inheritedDamageResistances:
            let changes: [SetChange<Susceptible>] = try container.decodeChanges(
                forKey: key,
                configuration: .damageResistance,
            )
            for change in changes {
                try inherited.damageResistances.apply(change)
            }
        case .inheritedNamePrefix: namePrefix = try container.decode(NewValue<String>.self, forKey: key).value
        case .inheritedNameSuffix: nameSuffix = try container.decode(NewValue<String>.self, forKey: key).value
        case .inheritedPage: inherited.page = try container.decode(NewValue<Page>.self, forKey: key).value
        case .inheritedRarity: inherited.rarity = try container.decode(NewValue<Rarity>.self, forKey: key).value
        case .inheritedSource: inherited.source = try container.decode(NewValue<String>.self, forKey: key).value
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
        case .name, .source, .copy, .copyOf, .isEditionInferred: break
        case .referenceSources: inherited.referenceSources = parent.inherited.referenceSources
        case .edition:
            if source == parent.source {
                _edition = parent._edition
                isEditionInferred = parent.isEditionInferred
            }
        case .type: type = parent.type
        case .requirements: requirements = parent.requirements
        case .exclusions: exclusions = parent.exclusions
        case .isAmmunition: isAmmunition = parent.isAmmunition
        case .entries: entries = parent.entries
        case .inherited:
            costChange = parent.costChange
            weightChange = parent.weightChange
            nameRemoved = parent.nameRemoved
            isBarding = parent.isBarding
            removesStealthDisadvantage = parent.removesStealthDisadvantage
            removesStrengthRequirement = parent.removesStrengthRequirement

            // Keep what has a key of its own, either on the variant or as one that a copy can change.
            let own = inherited
            inherited = parent.inherited
            inherited.name = own.name
            inherited.source = own.source
            inherited.referenceSources = own.referenceSources
            inherited._edition = own._edition
            inherited.isEditionInferred = own.isEditionInferred
            inherited.hasFluff = own.hasFluff
            inherited.hasFluffImages = own.hasFluffImages
            inherited.page = own.page
            inherited.srd52 = own.srd52
            inherited.basicRules2024 = own.basicRules2024
            inherited.rarity = own.rarity
            inherited.damageResistances = own.damageResistances
            inherited.entries = own.entries
            inherited.classFeatures = own.classFeatures
            inherited.lootTables = own.lootTables
        case .customProperties: customProperties = parent.customProperties
        case .hasFluff: inherited.hasFluff = parent.inherited.hasFluff
        case .hasFluffImages: inherited.hasFluffImages = parent.inherited.hasFluffImages
        case .inheritedEntries: inherited.entries = parent.inherited.entries
        case .inheritedNamePrefix: namePrefix = parent.namePrefix
        case .inheritedNameSuffix: nameSuffix = parent.nameSuffix
        case .inheritedPage: inherited.page = parent.inherited.page
        case .inheritedRarity: inherited.rarity = parent.inherited.rarity
        case .inheritedSource: break // A copy always has its own.
        case .inheritedAddedProperties: addedProperties = parent.addedProperties
        case .inheritedDamageResistances: inherited.damageResistances = parent.inherited.damageResistances
        case .inheritedClassFeatures: inherited.classFeatures = parent.inherited.classFeatures
        case .inheritedLootTables: inherited.lootTables = parent.inherited.lootTables
        case .inheritedSRD52: inherited.srd52 = parent.inherited.srd52
        case .inheritedBasicRules2024: inherited.basicRules2024 = parent.inherited.basicRules2024
        }
    }
}

/// Change that gives a property a new value.
private struct NewValue<Value: Decodable>: Decodable {
    enum CodingKeys: String, CodingKey {
        case mode
        case value
    }

    /// New value of the property.
    let value: Value

    init(from decoder: any Decoder) throws {
        // {"mode": "setProp", "value": "rare"}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let mode = try container.decode(String.self, forKey: .mode)
        guard mode == "setProp" else {
            throw DecodingError.dataCorruptedError(
                forKey: .mode,
                in: container,
                debugDescription: "Unknown change to a value: \(mode)",
            )
        }
        value = try container.decode(Value.self, forKey: .value)
    }
}
