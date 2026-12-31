//
//  BastionFacility+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension BastionFacility: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case alias
        case source
        case otherSources
        case referenceSources
        case page
        case srd
        case srd52
        case basicRules
        case basicRules2024
        case reprintedAs
        case type = "facilityType"
        case level
        case prerequisites = "prerequisite"
        case spaces = "space"
        case hirelings
        case orders
        case entries
        case hasFluff
        case hasFluffImages
        // TODO: brew fluff.
        case copy = "_copy"

        /// Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
        case edition = "_edition"
    }

    public init(from decoder: any Decoder) throws {
        try self.init(from: decoder, startingFrom: nil)
    }

    /// Decodes what a facility writes for itself.
    /// - Parameters:
    ///   - decoder: Decoder for the facility.
    ///   - parent: Facility that a copy starts from, or `nil` when the facility is not a copy. The copy takes the type,
    ///     which every facility must have, from it.
    /// - Throws: `DecodingError` when the data is not valid.
    init(from decoder: any Decoder, startingFrom parent: Self?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        alias = try container.decodeIfPresent(Set<String>.self, forKey: .alias) ?? []
        source = try container.decode(String.self, forKey: .source)
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        type = try container.decodeIfPresent(FacilityType.self, forKey: .type)
            ?? parent?.type
            ?? container.decode(FacilityType.self, forKey: .type)
        level = try container.decodeIfPresent(Int.self, forKey: .level)
        prerequisites = try container.decodeIfPresent([Prerequisite].self, forKey: .prerequisites) ?? []
        spaces = try container.decodeIfPresent(Set<Space>.self, forKey: .spaces) ?? []
        hirelings = try container.decodeIfPresent(Set<HirelingCount>.self, forKey: .hirelings) ?? []
        orders = try container.decodeIfPresent(Set<Order>.self, forKey: .orders) ?? []
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
        hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages) ?? false
        copyOf = try container.decodeIfPresent(UID.self, forKey: .copyOf)
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(!alias.isEmpty ? alias : nil, forKey: .alias)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encode(type, forKey: .type)
        try container.encodeIfPresent(level, forKey: .level)
        try container.encodeIfPresent(!prerequisites.isEmpty ? prerequisites : nil, forKey: .prerequisites)
        try container.encodeIfPresent(!spaces.isEmpty ? spaces.sorted() : nil, forKey: .spaces)
        try container.encodeIfPresent(!hirelings.isEmpty ? hirelings.sorted() : nil, forKey: .hirelings)
        try container.encodeIfPresent(!orders.isEmpty ? orders.sorted() : nil, forKey: .orders)
        try container.encode(entries, forKey: .entries)
        try container.encodeIfPresent(hasFluff ? true : nil, forKey: .hasFluff)
        try container.encodeIfPresent(hasFluffImages ? true : nil, forKey: .hasFluffImages)
        try container.encodeIfPresent(copyOf, forKey: .copyOf, configuration: .object)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
