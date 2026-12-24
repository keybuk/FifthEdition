//
//  ResourceCost+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension ResourceCost: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case amount
        case amountMin
        case amountMax
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        if container.contains(.amountMin) {
            // {"name": "Sorcery Point", "amountMin": 1, "amountMax": 9}
            let minimum = try container.decode(Int.self, forKey: .amountMin)
            let maximum = try container.decode(Int.self, forKey: .amountMax)
            guard minimum <= maximum else {
                throw DecodingError.dataCorruptedError(
                    forKey: .amountMax,
                    in: container,
                    debugDescription: "Maximum is less than minimum: \(maximum)",
                )
            }
            amount = minimum...maximum
        } else {
            // {"name": "Sorcery Point", "amount": 2}, or {"name": "Sorcery Point"} for one.
            let value = try container.decodeIfPresent(Int.self, forKey: .amount) ?? 1
            amount = value...value
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        if amount.lowerBound != amount.upperBound {
            try container.encode(amount.lowerBound, forKey: .amountMin)
            try container.encode(amount.upperBound, forKey: .amountMax)
        } else if amount != 1...1 {
            try container.encode(amount.lowerBound, forKey: .amount)
        }
    }
}
