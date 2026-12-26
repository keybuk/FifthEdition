//
//  Boon+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

extension Boon: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case page
        case otherSources
        case referenceSources
        case reprintedAs
        case type
        case abilityScoreAdjustment = "abilityEntry"
        case signatureSpells
        case entries
        // TODO: _copy.
        // TODO: brew foundrySystem, foundryActivities, foundryFlags, foundryEffects, foundryImg, foundryAdvice.
        // TODO: brew _foundryMerge.
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        type = try container.decode(BoonType.self, forKey: .type)
        abilityScoreAdjustment = try container.decodeIfPresent(Entry.self, forKey: .abilityScoreAdjustment)
        signatureSpells = try container.decodeNestedEntryIfPresent(forKey: .signatureSpells)
        entries = try container.decode([Entry].self, forKey: .entries)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encode(type, forKey: .type)
        try container.encodeIfPresent(abilityScoreAdjustment, forKey: .abilityScoreAdjustment)
        try container.encodeNestedEntryIfPresent(signatureSpells, forKey: .signatureSpells)
        try container.encode(entries, forKey: .entries)
    }
}
