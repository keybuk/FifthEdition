//
//  SpellSources+SpellOptionalFeature+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

extension SpellSources.SpellOptionalFeature: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case types = "featureType"
    }

    public init(from decoder: any Decoder) throws {
        // {"name": "Pact of the Tome", "source": "PHB", "featureType": ["PB"]}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        types = try container.decodeIfPresent(
            Set<OptionalFeatureType>.self,
            forKey: .types,
            configuration: .tag,
        ) ?? []
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(!types.isEmpty ? types : nil, forKey: .types, configuration: .tag)
    }
}
