//
//  HoardValuables+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension HoardValuables: Codable {
    enum CodingKeys: String, CodingKey {
        case value = "type"
        case rows = "typeTable"
        case amount
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        value = if container.contains(.rows) {
            // {"typeTable": [{"min": 1, "max": 43, "type": 10}, ...], "amount": "2d8"}
            try .rolled(container.decode([Row].self, forKey: .rows))
        } else {
            // {"type": 10, "amount": "2d6"}
            try .fixed(container.decode(Int.self, forKey: .value))
        }
        amount = try container.decode(Dice.self, forKey: .amount)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch value {
        case let .fixed(value): try container.encode(value, forKey: .value)
        case let .rolled(rows): try container.encode(rows, forKey: .rows)
        }
        try container.encode(amount, forKey: .amount)
    }
}

extension HoardValuables.Row: Codable {
    enum CodingKeys: String, CodingKey {
        case min
        case max
        case value = "type"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        rolls = try container.decodeRange(from: .min, to: .max)
        value = try container.decode(Int.self, forKey: .value)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeRange(rolls, from: .min, to: .max)
        try container.encode(value, forKey: .value)
    }
}
