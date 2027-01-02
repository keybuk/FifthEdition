//
//  Object+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Object: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case source
        case page
        case reprintedAs
        case size
        case creatureType
        case type = "objectType"
        case str
        case dex
        case con
        case int
        case wis
        case cha
        case armorClass = "ac"
        case hitPoints = "hp"
        case speeds = "speed"
        case senses
        case damageResistances = "resist"
        case conditionImmunities = "conditionImmune"
        case damageImmunities = "immune"
        case damageVulnerabilities = "vulnerable"
        case entries
        case actionEntries
        case token
        case tokenUrl
        case tokenHref
        case tokenHref3D = "tokenHref3d"
        case tokenCredit
        case isTokenCustom = "tokenCustom"
        case foundryTokenScale
        case art = "altArt"
        case isNPC = "isNpc"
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
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        size = try Sizes(container.decodeIfPresent(Set<Size>.self, forKey: .size) ?? [])
        creatureType = try container.decodeIfPresent(CreatureTypes.self, forKey: .creatureType)
        // A vehicle that is an object has no type.
        type = try container.decodeIfPresent(ObjectType.self, forKey: .type, configuration: .tag) ?? .unknown
        abilities[.strength] = try container.decodeIfPresent(AbilityScore.self, forKey: .str)
        abilities[.dexterity] = try container.decodeIfPresent(AbilityScore.self, forKey: .dex)
        abilities[.constitution] = try container.decodeIfPresent(AbilityScore.self, forKey: .con)
        abilities[.intelligence] = try container.decodeIfPresent(AbilityScore.self, forKey: .int)
        abilities[.wisdom] = try container.decodeIfPresent(AbilityScore.self, forKey: .wis)
        abilities[.charisma] = try container.decodeIfPresent(AbilityScore.self, forKey: .cha)
        armorClass = try container.decodeIfPresent(ArmorClass.self, forKey: .armorClass)
        hitPoints = try container.decodeIfPresent(HitPoints.self, forKey: .hitPoints)
        speeds = try container.decodeIfPresent(Speeds.self, forKey: .speeds)
        senses = try container.decodeIfPresent(Set<SenseRange>.self, forKey: .senses) ?? []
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
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        actionEntries = try container.decodeIfPresent([Entry].self, forKey: .actionEntries) ?? []
        token = try container.decodeIfPresent(CreatureToken.self, forKey: .token)
        tokenHref = try container.decodeTokenHrefIfPresent(forKey: .tokenHref, orURLForKey: .tokenUrl)
        tokenHref3D = try container.decodeIfPresent(MediaHref.self, forKey: .tokenHref3D)
        tokenCredit = try container.decodeIfPresent(String.self, forKey: .tokenCredit)
        isTokenCustom = try container.decodeIfPresent(Bool.self, forKey: .isTokenCustom) ?? false
        foundryTokenScale = try container.decodeIfPresent(Float.self, forKey: .foundryTokenScale)
        art = try container.decodeIfPresent([ArtItem].self, forKey: .art) ?? []
        isNPC = try container.decodeIfPresent(Bool.self, forKey: .isNPC) ?? false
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
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encodeIfPresent(!size.sizes.isEmpty ? size.sizes : nil, forKey: .size)
        try container.encodeIfPresent(creatureType, forKey: .creatureType)
        try container.encode(type, forKey: .type, configuration: .tag)
        try container.encodeIfPresent(abilities[.strength], forKey: .str)
        try container.encodeIfPresent(abilities[.dexterity], forKey: .dex)
        try container.encodeIfPresent(abilities[.constitution], forKey: .con)
        try container.encodeIfPresent(abilities[.intelligence], forKey: .int)
        try container.encodeIfPresent(abilities[.wisdom], forKey: .wis)
        try container.encodeIfPresent(abilities[.charisma], forKey: .cha)
        try container.encodeIfPresent(armorClass, forKey: .armorClass)
        try container.encodeIfPresent(hitPoints, forKey: .hitPoints)
        try container.encodeIfPresent(speeds, forKey: .speeds)
        try container.encodeIfPresent(!senses.isEmpty ? senses : nil, forKey: .senses)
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
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encodeIfPresent(!actionEntries.isEmpty ? actionEntries : nil, forKey: .actionEntries)
        try container.encodeIfPresent(token, forKey: .token)
        try container.encodeIfPresent(tokenHref, forKey: .tokenHref)
        try container.encodeIfPresent(tokenHref3D, forKey: .tokenHref3D)
        try container.encodeIfPresent(tokenCredit, forKey: .tokenCredit)
        try container.encodeIfPresent(isTokenCustom ? true : nil, forKey: .isTokenCustom)
        try container.encodeIfPresent(foundryTokenScale, forKey: .foundryTokenScale)
        try container.encodeIfPresent(!art.isEmpty ? art : nil, forKey: .art)
        try container.encodeIfPresent(isNPC ? true : nil, forKey: .isNPC)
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
