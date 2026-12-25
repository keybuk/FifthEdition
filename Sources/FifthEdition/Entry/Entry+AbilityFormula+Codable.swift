//
//  Entry+AbilityFormula+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.AbilityFormula: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        attributes = try container.decode([Attribute].self, forKey: .attributes)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(attributes, forKey: .attributes)
        try encodeCommonProperties(to: &container)
    }
}
