//
//  EffectRange+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

extension EffectRange: Codable {
    enum CodingKeys: String, CodingKey {
        case shape = "type"
        case distance
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        shape = try container.decode(EffectShape.self, forKey: .shape)
        distance = try container.decodeIfPresent(EffectDistance.self, forKey: .distance)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(shape, forKey: .shape)
        try container.encodeIfPresent(distance, forKey: .distance)
    }
}
