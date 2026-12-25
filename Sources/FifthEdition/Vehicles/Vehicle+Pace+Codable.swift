//
//  Vehicle+Pace+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Vehicle.Pace: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let milesPerHour = try? container.decode(Double.self) {
            // 4
            self.init(milesPerHour)
        } else {
            // "4½"
            let string = try container.decode(String.self)
            guard let value = Self(string: string) else {
                throw DecodingError.dataCorruptedError(
                    in: container,
                    debugDescription: "Expected a number of miles: \(string)",
                )
            }
            self = value
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        if let string {
            try container.encode(string)
        } else {
            try container.encode(milesPerHour)
        }
    }
}

extension Vehicle.Pace {
    /// Characters for the fractions of a mile, and their values.
    private static let fractions: KeyValuePairs<Character, Double> = ["¼": 0.25, "½": 0.5, "¾": 0.75]

    /// Initialize a pace from a number with a fraction, such as "4½".
    /// - Parameter string: Whole number of miles, which may be left out, followed by the character for a fraction.
    init?(string: String) {
        guard let fraction = Self.fractions.first(where: { $0.key == string.last }) else { return nil }

        let digits = string.dropLast()
        guard let whole = digits.isEmpty ? 0 : Int(digits) else { return nil }

        self.init(Double(whole) + fraction.value)
    }

    /// The pace as a number with a fraction, such as "4½", or `nil` when it isn't one.
    var string: String? {
        let whole = milesPerHour.rounded(.down)
        guard let fraction = Self.fractions.first(where: { $0.value == milesPerHour - whole }) else { return nil }

        return whole == 0 ? String(fraction.key) : "\(Int(whole))\(fraction.key)"
    }
}
