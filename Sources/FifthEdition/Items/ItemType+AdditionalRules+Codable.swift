//
//  ItemType+AdditionalRules+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension ItemType.AdditionalRules: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case appliesTo
        case entries
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        appliesTo = try container.decode(Sourced<ItemType>.self, forKey: .appliesTo)
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encode(appliesTo, forKey: .appliesTo)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
    }
}
