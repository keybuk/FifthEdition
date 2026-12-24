//
//  Item+Dimensions+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Item.Dimensions: Codable {
    enum CodingKeys: String, CodingKey {
        case length = "l"
        case width = "w"
        case thickness = "h"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        length = try container.decodeIfPresent(Double.self, forKey: .length)
        width = try container.decodeIfPresent(Double.self, forKey: .width)
        thickness = try container.decodeIfPresent(Double.self, forKey: .thickness)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(length, forKey: .length)
        try container.encodeIfPresent(width, forKey: .width)
        try container.encodeIfPresent(thickness, forKey: .thickness)
    }
}
