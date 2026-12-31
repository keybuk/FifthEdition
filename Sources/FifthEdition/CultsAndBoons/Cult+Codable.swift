//
//  Cult+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

extension Cult: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case source
        case page
        case otherSources
        case referenceSources
        case reprintedAs
        case isLegacy = "legacy"
        case type
        case goal
        case cultists
        case signatureSpells
        case entries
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

    /// Decodes what a cult writes for itself.
    /// - Parameters:
    ///   - decoder: Decoder for the cult.
    ///   - parent: Cult that a copy starts from, or `nil` when the cult is not a copy. The copy takes the description,
    ///     which every cult must have, from it.
    /// - Throws: `DecodingError` when the data is not valid.
    init(from decoder: any Decoder, startingFrom parent: Self?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        isLegacy = try container.decodeIfPresent(Bool.self, forKey: .isLegacy) ?? false
        type = try container.decodeIfPresent(CultType.self, forKey: .type)
        goal = try container.decodeNestedEntryIfPresent(forKey: .goal)
        cultists = try container.decodeNestedEntryIfPresent(forKey: .cultists)
        signatureSpells = try container.decodeNestedEntryIfPresent(forKey: .signatureSpells)
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries)
            ?? parent?.entries
            ?? container.decode([Entry].self, forKey: .entries)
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
        try container.encodeIfPresent(type, forKey: .type)
        try container.encodeNestedEntryIfPresent(goal, forKey: .goal)
        try container.encodeNestedEntryIfPresent(cultists, forKey: .cultists)
        try container.encodeNestedEntryIfPresent(signatureSpells, forKey: .signatureSpells)
        try container.encode(entries, forKey: .entries)
        try container.encodeIfPresent(copyOf, forKey: .copyOf, configuration: .object)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
