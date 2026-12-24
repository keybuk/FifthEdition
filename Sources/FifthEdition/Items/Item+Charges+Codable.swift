//
//  Item+Charges+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Item.Charges: Codable {
    enum CodingKeys: String, CodingKey {
        case maximum = "charges"
        case recharge
        case rechargeAmount
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        maximum = try container.decodeChargesIfPresent(forKey: .maximum)
        recharge = try container.decodeIfPresent(Item.Recharge.self, forKey: .recharge)
        rechargeAmount = try container.decodeChargesIfPresent(forKey: .rechargeAmount)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeChargesIfPresent(maximum, forKey: .maximum)
        try container.encodeIfPresent(recharge, forKey: .recharge)
        try container.encodeChargesIfPresent(rechargeAmount, forKey: .rechargeAmount)
    }
}

private extension KeyedDecodingContainer {
    /// Decodes a number of charges.
    /// - Parameter key: Key of the number.
    /// - Returns: The number, or `nil` when there isn't one.
    /// - Throws: `DecodingError` when the value isn't a number or dice.
    func decodeChargesIfPresent(forKey key: Key) throws -> Dice? {
        guard contains(key) else { return nil }

        // 7
        if let number = try? decode(Int.self, forKey: key) {
            return Dice(integerLiteral: number)
        }

        // "{@dice 1d6 + 1}"
        let string = try decode(String.self, forKey: key)
        let formula = if string.hasPrefix("{@dice "), string.hasSuffix("}") {
            String(string.dropFirst("{@dice ".count).dropLast())
        } else {
            string
        }
        guard let dice = Dice(string: formula) else {
            throw DecodingError.dataCorruptedError(
                forKey: key,
                in: self,
                debugDescription: "Unknown number of charges: \(string)",
            )
        }
        return dice
    }
}

private extension KeyedEncodingContainer {
    /// Encodes a number of charges.
    /// - Parameters:
    ///   - charges: The number, or `nil` when there isn't one.
    ///   - key: Key of the number.
    /// - Throws: `EncodingError` when the number can't be encoded.
    mutating func encodeChargesIfPresent(_ charges: Dice?, forKey key: Key) throws {
        guard let charges else { return }

        if case let .fixed(number) = charges, let number = Int(exactly: number) {
            try encode(number, forKey: key)
        } else {
            try encode("{@dice \(charges.string)}", forKey: key)
        }
    }
}
