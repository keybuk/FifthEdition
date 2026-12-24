//
//  Item+Light+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Item.Light: Codable {
    enum CodingKeys: String, CodingKey {
        case bright
        case dim
        case shape
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        bright = try container.decodeIfPresent(Double.self, forKey: .bright)
        dim = try container.decodeIfPresent(Double.self, forKey: .dim)
        shape = try container.decodeIfPresent(Shape.self, forKey: .shape) ?? .radius
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(bright, forKey: .bright)
        try container.encodeIfPresent(dim, forKey: .dim)
        try container.encodeIfPresent(shape != .radius ? shape : nil, forKey: .shape)
    }
}
