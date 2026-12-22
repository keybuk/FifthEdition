//
//  Entry+Ingredient+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.Ingredient: Codable {
    /// Prefix of the coding keys for the amounts of an ingredient.
    static let amountPrefix = "amount"

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entry = try container.decode(Entry.self, forKey: .entry)
        try decodeCommonProperties(from: container)

        // {"type": "ingredient", "entry": "{=amount1/v} cups of flour", "amount1": 2}
        let amountsContainer = try decoder.container(keyedBy: DynamicCodingKey.self)
        for key in amountsContainer.allKeys where key.stringValue.hasPrefix(Self.amountPrefix) {
            guard let index = Int(key.stringValue.dropFirst(Self.amountPrefix.count)) else {
                throw DecodingError.dataCorruptedError(
                    forKey: key,
                    in: amountsContainer,
                    debugDescription: "Unknown ingredient amount: \(key.stringValue)",
                )
            }
            amounts[index] = try amountsContainer.decode(Double.self, forKey: key)
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(entry, forKey: .entry)
        try encodeCommonProperties(to: &container)

        if !amounts.isEmpty {
            var amountsContainer = encoder.container(keyedBy: DynamicCodingKey.self)
            for (index, amount) in amounts {
                try amountsContainer.encode(amount, forKey: DynamicCodingKey("\(Self.amountPrefix)\(index)"))
            }
        }
    }
}
