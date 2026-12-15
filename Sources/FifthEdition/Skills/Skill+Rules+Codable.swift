//
//  Skill+Rules+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

extension Skill.Rules: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case page
        case reprintedAs
        case ability
        case entries
        case srd
        case srd52
        case basicRules
        case basicRules2024
        // TODO: _copy
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        if let abbreviation = try container.decodeIfPresent(String.self, forKey: .ability) {
            guard let ability = Ability(codingKey: DynamicCodingKey(stringValue: abbreviation)) else {
                throw DecodingError.dataCorruptedError(forKey: .ability,
                                                       in: container,
                                                       debugDescription: "Unknown ability")
            }
            self.ability = ability
        } else {
            ability = nil
        }
        entries = try container.decode([Entry].self, forKey: .entries)
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encodeIfPresent(ability?.codingKey.stringValue, forKey: .ability)
        try container.encode(entries, forKey: .entries)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
    }
}
