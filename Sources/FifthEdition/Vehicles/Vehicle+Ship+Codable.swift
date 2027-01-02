//
//  Vehicle+Ship+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Vehicle.Ship: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case source
        case page
        case otherSources
        case referenceSources
        case reprintedAs
        case isLegacy = "legacy"
        case terrains = "terrain"
        case size
        case dimensions
        case capCrew
        case capCrewNote
        case capPassenger
        case cargo = "capCargo"
        case pace
        case str
        case dex
        case con
        case int
        case wis
        case cha
        case damageResistances = "resist"
        case conditionImmunities = "conditionImmune"
        case damageImmunities = "immune"
        case damageVulnerabilities = "vulnerable"
        case actionThresholds
        case actions = "action"
        case hull
        case controls = "control"
        case movements = "movement"
        case weapons = "weapon"
        case otherComponents = "other"
        case traits = "trait"
        case token
        case tokenUrl
        case tokenHref
        case tokenHref3D = "tokenHref3d"
        case tokenCredit
        case isTokenCustom = "tokenCustom"
        case hasToken
        case hasFluff
        case hasFluffImages
        case srd
        case srd52
        case basicRules
        case basicRules2024
        case copy = "_copy"

        /// Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
        case edition = "_edition"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        isLegacy = try container.decodeIfPresent(Bool.self, forKey: .isLegacy) ?? false
        terrains = try container.decodeIfPresent(Set<Vehicle.Terrain>.self, forKey: .terrains) ?? []
        size = try container.decodeIfPresent(Size.self, forKey: .size)
        dimensions = try container.decodeIfPresent(Vehicle.Dimensions.self, forKey: .dimensions)
        // The capacity is beside the other properties, not in an object of its own.
        capacity = try Vehicle.Capacity(from: decoder)
        cargo = try container.decodeIfPresent(Vehicle.Cargo.self, forKey: .cargo)
        pace = try container.decodeIfPresent(Vehicle.Pace.self, forKey: .pace)
        abilities[.strength] = try container.decodeIfPresent(AbilityScore.self, forKey: .str)
        abilities[.dexterity] = try container.decodeIfPresent(AbilityScore.self, forKey: .dex)
        abilities[.constitution] = try container.decodeIfPresent(AbilityScore.self, forKey: .con)
        abilities[.intelligence] = try container.decodeIfPresent(AbilityScore.self, forKey: .int)
        abilities[.wisdom] = try container.decodeIfPresent(AbilityScore.self, forKey: .wis)
        abilities[.charisma] = try container.decodeIfPresent(AbilityScore.self, forKey: .cha)
        damageResistances = try container.decodeIfPresent(
            Set<Susceptible>.self,
            forKey: .damageResistances,
            configuration: .damageResistance,
        ) ?? []
        conditionImmunities = try container.decodeIfPresent(
            Set<Susceptible>.self,
            forKey: .conditionImmunities,
            configuration: .conditionImmunity,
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
        actionThresholds = try container.decodeIfPresent([Int: Int].self, forKey: .actionThresholds) ?? [:]
        actions = try container.decodeIfPresent([Entry].self, forKey: .actions) ?? []
        hull = try container.decodeIfPresent(Vehicle.Hull.self, forKey: .hull)
        controls = try container.decodeIfPresent([Vehicle.Ship.Component].self, forKey: .controls) ?? []
        movements = try container.decodeIfPresent([Vehicle.Ship.Component].self, forKey: .movements) ?? []
        weapons = try container.decodeIfPresent([Vehicle.Ship.Component].self, forKey: .weapons) ?? []
        otherComponents = try container.decodeIfPresent([Vehicle.Ship.Component].self, forKey: .otherComponents) ?? []
        traits = try container.decodeIfPresent([Creature.Trait].self, forKey: .traits) ?? []
        token = try container.decodeIfPresent(CreatureToken.self, forKey: .token)
        tokenHref = try container.decodeTokenHrefIfPresent(forKey: .tokenHref, orURLForKey: .tokenUrl)
        tokenHref3D = try container.decodeIfPresent(MediaHref.self, forKey: .tokenHref3D)
        tokenCredit = try container.decodeIfPresent(String.self, forKey: .tokenCredit)
        isTokenCustom = try container.decodeIfPresent(Bool.self, forKey: .isTokenCustom) ?? false
        hasToken = try container.decodeIfPresent(Bool.self, forKey: .hasToken) ?? false
        hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
        hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages) ?? false
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        copyOf = try container.decodeIfPresent(UID.self, forKey: .copyOf)
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encodeIfPresent(isLegacy ? true : nil, forKey: .isLegacy)
        try container.encodeIfPresent(!terrains.isEmpty ? terrains : nil, forKey: .terrains)
        try container.encodeIfPresent(size, forKey: .size)
        try container.encodeIfPresent(dimensions, forKey: .dimensions)
        try capacity.encode(to: encoder)
        try container.encodeIfPresent(cargo, forKey: .cargo)
        try container.encodeIfPresent(pace, forKey: .pace)
        try container.encodeIfPresent(abilities[.strength], forKey: .str)
        try container.encodeIfPresent(abilities[.dexterity], forKey: .dex)
        try container.encodeIfPresent(abilities[.constitution], forKey: .con)
        try container.encodeIfPresent(abilities[.intelligence], forKey: .int)
        try container.encodeIfPresent(abilities[.wisdom], forKey: .wis)
        try container.encodeIfPresent(abilities[.charisma], forKey: .cha)
        try container.encodeIfPresent(
            !damageResistances.isEmpty ? damageResistances : nil,
            forKey: .damageResistances,
            configuration: .damageResistance,
        )
        try container.encodeIfPresent(
            !conditionImmunities.isEmpty ? conditionImmunities : nil,
            forKey: .conditionImmunities,
            configuration: .conditionImmunity,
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
        try container.encodeIfPresent(!actionThresholds.isEmpty ? actionThresholds : nil, forKey: .actionThresholds)
        try container.encodeIfPresent(!actions.isEmpty ? actions : nil, forKey: .actions)
        try container.encodeIfPresent(hull, forKey: .hull)
        try container.encodeIfPresent(!controls.isEmpty ? controls : nil, forKey: .controls)
        try container.encodeIfPresent(!movements.isEmpty ? movements : nil, forKey: .movements)
        try container.encodeIfPresent(!weapons.isEmpty ? weapons : nil, forKey: .weapons)
        try container.encodeIfPresent(!otherComponents.isEmpty ? otherComponents : nil, forKey: .otherComponents)
        try container.encodeIfPresent(!traits.isEmpty ? traits : nil, forKey: .traits)
        try container.encodeIfPresent(token, forKey: .token)
        try container.encodeIfPresent(tokenHref, forKey: .tokenHref)
        try container.encodeIfPresent(tokenHref3D, forKey: .tokenHref3D)
        try container.encodeIfPresent(tokenCredit, forKey: .tokenCredit)
        try container.encodeIfPresent(isTokenCustom ? true : nil, forKey: .isTokenCustom)
        try container.encodeIfPresent(hasToken ? true : nil, forKey: .hasToken)
        try container.encodeIfPresent(hasFluff ? true : nil, forKey: .hasFluff)
        try container.encodeIfPresent(hasFluffImages ? true : nil, forKey: .hasFluffImages)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
        try container.encodeIfPresent(copyOf, forKey: .copyOf, configuration: .object)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
