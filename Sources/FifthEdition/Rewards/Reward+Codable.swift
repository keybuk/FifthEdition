//
//  Reward+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

extension Reward: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case source
        case otherSources
        case referenceSources
        case page
        case isLegacy = "legacy"
        case reprintedAs
        case type
        case abilityScoreAdjustment = "abilityEntry"
        case rarity
        case additionalSpells
        case entries
        case seeAlsoFacilities = "seeAlsoFacility"
        case hasFluff
        case hasFluffImages
        // TODO: brew foundrySystem, foundryActivities, foundryFlags, foundryEffects, foundryImg, foundryAdvice.
        // TODO: brew _foundryMerge.
        case copy = "_copy"

        /// Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
        case edition = "_edition"
    }

    public init(from decoder: any Decoder) throws {
        try self.init(from: decoder, startingFrom: nil)
    }

    /// Decodes what a reward writes for itself.
    /// - Parameters:
    ///   - decoder: Decoder for the reward.
    ///   - parent: Reward that a copy starts from, or `nil` when the reward is not a copy. The copy takes the type and
    ///     description, which every reward must have, from it.
    /// - Throws: `DecodingError` when the data is not valid.
    init(from decoder: any Decoder, startingFrom parent: Self?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        isLegacy = try container.decodeIfPresent(Bool.self, forKey: .isLegacy) ?? false
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        type = try container.decodeIfPresent(RewardType.self, forKey: .type)
            ?? parent?.type
            ?? container.decode(RewardType.self, forKey: .type)
        abilityScoreAdjustment = try container.decodeIfPresent(Entry.self, forKey: .abilityScoreAdjustment)
        rarity = try container.decodeIfPresent(Rarity.self, forKey: .rarity)
        additionalSpells = try container.decodeIfPresent([AdditionalSpells].self, forKey: .additionalSpells) ?? []
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries)
            ?? parent?.entries
            ?? container.decode([Entry].self, forKey: .entries)
        seeAlsoFacilities = try container.decodeIfPresent(
            [UID].self,
            forKey: .seeAlsoFacilities,
            configuration: .defaultSource("XDMG"),
        ) ?? []
        hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
        hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages) ?? false
        copyOf = try container.decodeIfPresent(UID.self, forKey: .copyOf)
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(isLegacy ? true : nil, forKey: .isLegacy)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encode(type, forKey: .type)
        try container.encodeIfPresent(abilityScoreAdjustment, forKey: .abilityScoreAdjustment)
        try container.encodeIfPresent(rarity, forKey: .rarity)
        try container.encodeIfPresent(!additionalSpells.isEmpty ? additionalSpells : nil, forKey: .additionalSpells)
        try container.encode(entries, forKey: .entries)
        try container.encodeIfPresent(!seeAlsoFacilities.isEmpty ? seeAlsoFacilities : nil, forKey: .seeAlsoFacilities)
        try container.encodeIfPresent(hasFluff ? true : nil, forKey: .hasFluff)
        try container.encodeIfPresent(hasFluffImages ? true : nil, forKey: .hasFluffImages)
        try container.encodeIfPresent(copyOf, forKey: .copyOf, configuration: .object)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
