//
//  ResourcePool+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import Foundation

extension ResourcePool: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case recharge
        case type
        case count
        case number
        case faces
    }

    enum TypeCodingValues: String, Codable {
        case dicePool
        case pointPool
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        recharge = try container.decodeIfPresent(Item.Recharge.self, forKey: .recharge)
        type = switch try container.decode(TypeCodingValues.self, forKey: .type) {
        case .dicePool:
            // {"name": "Grit Dice", "type": "dicePool", "count": "1 + <$level$>", "number": 1, "faces": 6}
            try .dice(
                number: container.decode(Amount.self, forKey: .number),
                faces: container.decode(Amount.self, forKey: .faces),
            )
        case .pointPool:
            // {"name": "Psi Points", "type": "pointPool", "count": "ceil(<$level$> / 2)"}
            .points
        }
        count = try container.decode(Amount.self, forKey: .count)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(recharge, forKey: .recharge)
        switch type {
        case let .dice(number, faces):
            try container.encode(TypeCodingValues.dicePool, forKey: .type)
            try container.encode(count, forKey: .count)
            try container.encode(number, forKey: .number)
            try container.encode(faces, forKey: .faces)
        case .points:
            try container.encode(TypeCodingValues.pointPool, forKey: .type)
            try container.encode(count, forKey: .count)
        }
    }
}

extension ResourcePool.Amount: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        self = if let value = try? container.decode(Int.self) {
            .fixed(value)
        } else {
            try .formula(container.decode(String.self))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case let .fixed(value): try container.encode(value)
        case let .formula(formula): try container.encode(formula)
        }
    }
}
