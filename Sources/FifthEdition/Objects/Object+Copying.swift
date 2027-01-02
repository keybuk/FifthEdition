//
//  Object+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Foundation

extension Object: CopyableContent {
    /// Property that a copy of an object takes from its parent only when ``Copy/preserve`` holds it.
    public typealias PreservableProperty = TokenPrintingProperty
}

extension Object: CopyDecodable {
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
        case .actionEntries:
            let changes: [ListChange<Entry>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try actionEntries.apply(change)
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
        case .reprintedAs: reprintedAs = parent.reprintedAs
        case .size: size = parent.size
        case .creatureType: creatureType = parent.creatureType
        case .type: type = parent.type
        case .str: abilities[.strength] = parent.abilities[.strength]
        case .dex: abilities[.dexterity] = parent.abilities[.dexterity]
        case .con: abilities[.constitution] = parent.abilities[.constitution]
        case .int: abilities[.intelligence] = parent.abilities[.intelligence]
        case .wis: abilities[.wisdom] = parent.abilities[.wisdom]
        case .cha: abilities[.charisma] = parent.abilities[.charisma]
        case .armorClass: armorClass = parent.armorClass
        case .hitPoints: hitPoints = parent.hitPoints
        case .speeds: speeds = parent.speeds
        case .senses: senses = parent.senses
        case .damageResistances: damageResistances = parent.damageResistances
        case .conditionImmunities: conditionImmunities = parent.conditionImmunities
        case .damageImmunities: damageImmunities = parent.damageImmunities
        case .damageVulnerabilities: damageVulnerabilities = parent.damageVulnerabilities
        case .entries: entries = parent.entries
        case .actionEntries: actionEntries = parent.actionEntries
        case .token: token = parent.token
        // A copy may have its own under either key.
        case .tokenUrl, .tokenHref: tokenHref = tokenHref ?? parent.tokenHref
        case .tokenHref3D: tokenHref3D = parent.tokenHref3D
        case .tokenCredit: tokenCredit = parent.tokenCredit
        case .isTokenCustom: isTokenCustom = parent.isTokenCustom
        case .foundryTokenScale: foundryTokenScale = parent.foundryTokenScale
        case .art: art = parent.art
        case .isNPC: isNPC = parent.isNPC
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
