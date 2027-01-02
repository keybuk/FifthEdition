//
//  Vehicle+InfernalWarMachine+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Vehicle.InfernalWarMachine: Codable {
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
        case weight
        case creatureCapacity = "capCreature"
        case cargo = "capCargo"
        case speed
        case str
        case dex
        case con
        case int
        case wis
        case cha
        case hitPoints = "hp"
        case armorClass = "ac"
        case damageResistances = "resist"
        case conditionImmunities = "conditionImmune"
        case damageImmunities = "immune"
        case damageVulnerabilities = "vulnerable"
        case traits = "trait"
        case actionStations = "actionStation"
        case reactions = "reaction"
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
        weight = try container.decodeIfPresent(Double.self, forKey: .weight).map { .pounds($0) }
        creatureCapacity = try container.decodeIfPresent(Int.self, forKey: .creatureCapacity)
        cargo = try container.decodeIfPresent(Double.self, forKey: .cargo).map { .pounds($0) }
        speed = try container.decodeIfPresent(Int.self, forKey: .speed)
        abilities[.strength] = try container.decodeIfPresent(AbilityScore.self, forKey: .str)
        abilities[.dexterity] = try container.decodeIfPresent(AbilityScore.self, forKey: .dex)
        abilities[.constitution] = try container.decodeIfPresent(AbilityScore.self, forKey: .con)
        abilities[.intelligence] = try container.decodeIfPresent(AbilityScore.self, forKey: .int)
        abilities[.wisdom] = try container.decodeIfPresent(AbilityScore.self, forKey: .wis)
        abilities[.charisma] = try container.decodeIfPresent(AbilityScore.self, forKey: .cha)
        hitPoints = try container.decodeIfPresent(Vehicle.HitPoints.self, forKey: .hitPoints)
        armorClass = try container.decodeIfPresent(Int.self, forKey: .armorClass)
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
        traits = try container.decodeIfPresent([Creature.Trait].self, forKey: .traits) ?? []
        actionStations = try container.decodeIfPresent([Creature.Action].self, forKey: .actionStations) ?? []
        reactions = try container.decodeIfPresent([Creature.Action].self, forKey: .reactions) ?? []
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
        if case let .pounds(pounds, _)? = weight {
            try container.encode(pounds, forKey: .weight)
        }
        try container.encodeIfPresent(creatureCapacity, forKey: .creatureCapacity)
        if case let .pounds(pounds, _)? = cargo {
            try container.encode(pounds, forKey: .cargo)
        }
        try container.encodeIfPresent(speed, forKey: .speed)
        try container.encodeIfPresent(abilities[.strength], forKey: .str)
        try container.encodeIfPresent(abilities[.dexterity], forKey: .dex)
        try container.encodeIfPresent(abilities[.constitution], forKey: .con)
        try container.encodeIfPresent(abilities[.intelligence], forKey: .int)
        try container.encodeIfPresent(abilities[.wisdom], forKey: .wis)
        try container.encodeIfPresent(abilities[.charisma], forKey: .cha)
        try container.encodeIfPresent(hitPoints, forKey: .hitPoints)
        try container.encodeIfPresent(armorClass, forKey: .armorClass)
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
        try container.encodeIfPresent(!traits.isEmpty ? traits : nil, forKey: .traits)
        try container.encodeIfPresent(!actionStations.isEmpty ? actionStations : nil, forKey: .actionStations)
        try container.encodeIfPresent(!reactions.isEmpty ? reactions : nil, forKey: .reactions)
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
