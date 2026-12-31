//
//  Trap+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Trap: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case alias
        case type = "trapHazType"
        case source
        case page
        case otherSources
        case referenceSources
        case reprintedAs
        case entries
        case ratings = "rating"
        case trigger
        case duration
        case initiative
        case initiativeNote
        case effect
        case activeElements = "eActive"
        case dynamicElements = "eDynamic"
        case constantElements = "eConstant"
        case countermeasures
        case hauntBonus
        case isLegacy = "legacy"
        case hasFluff
        case hasFluffImages
        case srd
        case srd52
        case basicRules
        case basicRules2024

        /// Added by FifthEdition, and not part of the schema.
        case edition = "_edition"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        alias = try container.decodeIfPresent(Set<String>.self, forKey: .alias) ?? []
        type = try container.decode(TrapType.self, forKey: .type, configuration: .tag)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        entries = try container.decode([Entry].self, forKey: .entries)
        ratings = try container.decodeIfPresent(Set<ThreatRating>.self, forKey: .ratings) ?? []
        trigger = try container.decodeIfPresent([Entry].self, forKey: .trigger) ?? []
        duration = try container.decodeIfPresent(Set<EffectDuration>.self, forKey: .duration) ?? []
        if let turns = try container.decodeIfPresent(Initiative.Turns.self, forKey: .initiative) {
            initiative = try Initiative(turns, note: container.decodeIfPresent(String.self, forKey: .initiativeNote))
        }
        effect = try container.decodeIfPresent([Entry].self, forKey: .effect) ?? []
        activeElements = try container.decodeIfPresent([Entry].self, forKey: .activeElements) ?? []
        dynamicElements = try container.decodeIfPresent([Entry].self, forKey: .dynamicElements) ?? []
        constantElements = try container.decodeIfPresent([Entry].self, forKey: .constantElements) ?? []
        countermeasures = try container.decodeIfPresent([Entry].self, forKey: .countermeasures) ?? []
        hauntBonus = try container.decodeIfPresent(AbilityModifier.self, forKey: .hauntBonus)
        isLegacy = try container.decodeIfPresent(Bool.self, forKey: .isLegacy) ?? false
        hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
        hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages) ?? false
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(!alias.isEmpty ? alias : nil, forKey: .alias)
        try container.encode(type, forKey: .type, configuration: .tag)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encode(entries, forKey: .entries)
        try container.encodeIfPresent(!ratings.isEmpty ? ratings : nil, forKey: .ratings)
        try container.encodeIfPresent(!trigger.isEmpty ? trigger : nil, forKey: .trigger)
        try container.encodeIfPresent(!duration.isEmpty ? duration : nil, forKey: .duration)
        try container.encodeIfPresent(initiative?.turns, forKey: .initiative)
        try container.encodeIfPresent(initiative?.note, forKey: .initiativeNote)
        try container.encodeIfPresent(!effect.isEmpty ? effect : nil, forKey: .effect)
        try container.encodeIfPresent(!activeElements.isEmpty ? activeElements : nil, forKey: .activeElements)
        try container.encodeIfPresent(!dynamicElements.isEmpty ? dynamicElements : nil, forKey: .dynamicElements)
        try container.encodeIfPresent(!constantElements.isEmpty ? constantElements : nil, forKey: .constantElements)
        try container.encodeIfPresent(!countermeasures.isEmpty ? countermeasures : nil, forKey: .countermeasures)
        try container.encodeIfPresent(hauntBonus, forKey: .hauntBonus)
        try container.encodeIfPresent(isLegacy ? true : nil, forKey: .isLegacy)
        try container.encodeIfPresent(hasFluff ? true : nil, forKey: .hasFluff)
        try container.encodeIfPresent(hasFluffImages ? true : nil, forKey: .hasFluffImages)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
