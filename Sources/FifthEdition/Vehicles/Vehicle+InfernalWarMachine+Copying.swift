//
//  Vehicle+InfernalWarMachine+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Foundation

extension Vehicle.InfernalWarMachine: CopyableContent {
    /// Property that a copy of a war machine takes from its parent only when ``Copy/preserve`` holds it.
    public typealias PreservableProperty = TokenPrintingProperty
}

extension Vehicle.InfernalWarMachine: CopyDecodable {
    /// Makes the changes to one property.
    /// - Parameters:
    ///   - key: Key of the property.
    ///   - container: Container that holds the changes, under the key of the property that each is for.
    /// - Throws: `DecodingError` when the changes aren't valid or the property has none, and ``CopyError`` when a
    ///   change can't be made.
    mutating func change(_ key: CodingKeys, from container: KeyedDecodingContainer<CodingKeys>) throws {
        switch key {
        case .traits:
            let changes: [ListChange<Creature.Trait>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try traits.apply(change)
            }
        case .actionStations:
            let changes: [ListChange<Creature.Action>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try actionStations.apply(change)
            }
        case .reactions:
            let changes: [ListChange<Creature.Action>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try reactions.apply(change)
            }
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
        case .name, .source, .copy, .copyOf, .edition: break
        case .page: page = parent.page
        case .otherSources: otherSources = parent.otherSources
        case .referenceSources: referenceSources = parent.referenceSources
        case .reprintedAs: reprintedAs = parent.reprintedAs
        case .isLegacy: isLegacy = parent.isLegacy
        case .terrains: terrains = parent.terrains
        case .size: size = parent.size
        case .weight: weight = parent.weight
        case .creatureCapacity: creatureCapacity = parent.creatureCapacity
        case .cargo: cargo = parent.cargo
        case .speed: speed = parent.speed
        case .str: abilities[.strength] = parent.abilities[.strength]
        case .dex: abilities[.dexterity] = parent.abilities[.dexterity]
        case .con: abilities[.constitution] = parent.abilities[.constitution]
        case .int: abilities[.intelligence] = parent.abilities[.intelligence]
        case .wis: abilities[.wisdom] = parent.abilities[.wisdom]
        case .cha: abilities[.charisma] = parent.abilities[.charisma]
        case .hitPoints: hitPoints = parent.hitPoints
        case .armorClass: armorClass = parent.armorClass
        case .damageResistances: damageResistances = parent.damageResistances
        case .conditionImmunities: conditionImmunities = parent.conditionImmunities
        case .damageImmunities: damageImmunities = parent.damageImmunities
        case .damageVulnerabilities: damageVulnerabilities = parent.damageVulnerabilities
        case .traits: traits = parent.traits
        case .actionStations: actionStations = parent.actionStations
        case .reactions: reactions = parent.reactions
        case .token: token = parent.token
        // A copy may have its own under either key.
        case .tokenUrl, .tokenHref: tokenHref = tokenHref ?? parent.tokenHref
        case .tokenHref3D: tokenHref3D = parent.tokenHref3D
        case .tokenCredit: tokenCredit = parent.tokenCredit
        case .isTokenCustom: isTokenCustom = parent.isTokenCustom
        case .hasToken: hasToken = parent.hasToken
        case .hasFluff: hasFluff = parent.hasFluff
        case .hasFluffImages: hasFluffImages = parent.hasFluffImages
        case .srd: srd = parent.srd
        case .srd52: srd52 = parent.srd52
        case .basicRules: basicRules = parent.basicRules
        case .basicRules2024: basicRules2024 = parent.basicRules2024
        }
    }
}
