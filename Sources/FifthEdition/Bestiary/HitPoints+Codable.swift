//
//  HitPoints+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/19/26.
//

extension HitPoints: Codable {
    enum CodingKeys: String, CodingKey {
        case average
        case formula
        case special
        case isTemporary
    }

    public init(from decoder: any Decoder) throws {
        // Value is an integer, or an object with the formula field parsed into a Dice, or a special object.
        if let value = try? decoder.singleValueContainer().decode(Int.self) {
            self = .fixed(value)
            return
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        let isTemporary = try container.decodeIfPresent(Bool.self, forKey: .isTemporary) ?? false
        if let special = try container.decodeIfPresent(String.self, forKey: .special) {
            self = .special(special, isTemporary: isTemporary)
        } else {
            let formula = try container.decode(String.self, forKey: .formula)
            let average = try container.decode(Int.self, forKey: .average)

            if let notation = Dice(string: formula) {
                self = .hp(notation, given: average != notation.average ? average : nil, isTemporary: isTemporary)
            } else {
                self = .other(average, formula: formula, isTemporary: isTemporary)
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        if case let .fixed(value) = self {
            var container = encoder.singleValueContainer()
            try container.encode(value)
            return
        }

        var container = encoder.container(keyedBy: CodingKeys.self)
        let isTemporary: Bool
        switch self {
        case let .hp(notation, given, temporary):
            try container.encode(notation, forKey: .formula)
            try container.encode(given ?? notation.average, forKey: .average)
            isTemporary = temporary
        case let .other(average, formula, temporary):
            try container.encode(formula, forKey: .formula)
            try container.encode(average, forKey: .average)
            isTemporary = temporary
        case .fixed:
            // Encoded as a number above.
            return
        case let .special(special, temporary):
            try container.encode(special, forKey: .special)
            isTemporary = temporary
        }
        try container.encodeIfPresent(isTemporary ? true : nil, forKey: .isTemporary)
    }
}
