//
//  Vehicle+Ship+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Foundation

extension Vehicle.Ship: CopyableContent {
    /// Property that a copy of a ship takes from its parent only when ``Copy/preserve`` holds it.
    public typealias PreservableProperty = TokenPrintingProperty
}

extension Vehicle.Ship: CopyDecodable {
    /// Makes the changes to one property.
    /// - Parameters:
    ///   - key: Key of the property.
    ///   - container: Container that holds the changes, under the key of the property that each is for.
    /// - Throws: `DecodingError` when the changes aren't valid or the property has none, and ``CopyError`` when a
    ///   change can't be made.
    mutating func change(_ key: CodingKeys, from container: KeyedDecodingContainer<CodingKeys>) throws {
        switch key {
        case .actions:
            let changes: [ListChange<Entry>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try actions.apply(change)
            }
        case .controls:
            let changes: [ListChange<Vehicle.Ship.Component>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try controls.apply(change)
            }
        case .movements:
            let changes: [ListChange<Vehicle.Ship.Component>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try movements.apply(change)
            }
        case .weapons:
            let changes: [ListChange<Vehicle.Ship.Component>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try weapons.apply(change)
            }
        case .otherComponents:
            let changes: [ListChange<Vehicle.Ship.Component>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try otherComponents.apply(change)
            }
        case .traits:
            let changes: [ListChange<Creature.Trait>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try traits.apply(change)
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
        case .dimensions: dimensions = parent.dimensions
        case .capCrew: capacity.crew = parent.capacity.crew
        case .capCrewNote: capacity.crewNote = parent.capacity.crewNote
        case .capPassenger: capacity.passengers = parent.capacity.passengers
        case .cargo: cargo = parent.cargo
        case .pace: pace = parent.pace
        case .str: abilities[.strength] = parent.abilities[.strength]
        case .dex: abilities[.dexterity] = parent.abilities[.dexterity]
        case .con: abilities[.constitution] = parent.abilities[.constitution]
        case .int: abilities[.intelligence] = parent.abilities[.intelligence]
        case .wis: abilities[.wisdom] = parent.abilities[.wisdom]
        case .cha: abilities[.charisma] = parent.abilities[.charisma]
        case .damageResistances: damageResistances = parent.damageResistances
        case .conditionImmunities: conditionImmunities = parent.conditionImmunities
        case .damageImmunities: damageImmunities = parent.damageImmunities
        case .damageVulnerabilities: damageVulnerabilities = parent.damageVulnerabilities
        case .actionThresholds: actionThresholds = parent.actionThresholds
        case .actions: actions = parent.actions
        case .hull: hull = parent.hull
        case .controls: controls = parent.controls
        case .movements: movements = parent.movements
        case .weapons: weapons = parent.weapons
        case .otherComponents: otherComponents = parent.otherComponents
        case .traits: traits = parent.traits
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
