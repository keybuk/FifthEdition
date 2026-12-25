//
//  ActivationTime+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

extension ActivationTime: Codable {
    enum CodingKeys: String, CodingKey {
        case number
        case unit
        case condition
        case note
    }

    public init(from decoder: any Decoder) throws {
        // "Free"
        if let container = try? decoder.singleValueContainer(), let string = try? container.decode(String.self) {
            let unit = Unit(rawValue: string)
            guard !unit.hasAmount else {
                throw DecodingError.dataCorruptedError(
                    in: container,
                    debugDescription: "Activation time without an amount: \(string)",
                )
            }
            self = ActivationTime(unit)
            return
        }

        // {"number": 1, "unit": "action"}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        number = try container.decodeIfPresent(Int.self, forKey: .number)
        unit = try container.decode(Unit.self, forKey: .unit)
        condition = try container.decodeIfPresent(String.self, forKey: .condition)
        note = try container.decodeIfPresent(String.self, forKey: .note)
    }

    public func encode(to encoder: any Encoder) throws {
        if !unit.hasAmount, self == ActivationTime(unit) {
            var container = encoder.singleValueContainer()
            try container.encode(unit)
            return
        }

        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(number, forKey: .number)
        try container.encode(unit, forKey: .unit)
        try container.encodeIfPresent(condition, forKey: .condition)
        try container.encodeIfPresent(note, forKey: .note)
    }
}

private extension ActivationTime.Unit {
    /// Whether a time in this unit must have an amount. One without may be written as the unit alone, as homebrew does
    /// with units of its own.
    var hasAmount: Bool {
        Self(option: rawValue) != nil && self != .free && self != .varies
    }
}
