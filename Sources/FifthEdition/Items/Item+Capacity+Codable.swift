//
//  Item+Capacity+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Item.Capacity: Codable {
    enum CodingKeys: String, CodingKey {
        case weights = "weight"
        case volumes = "volume"
        case items = "item"
        case isWeightless = "weightless"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        weights = try container.decodeIfPresent([Double].self, forKey: .weights) ?? []
        volumes = try container.decodeIfPresent([Double].self, forKey: .volumes) ?? []
        // {"item": [{"arrow|phb": 60, "crossbow bolt|phb": 60}, {"javelin|phb": 18}]}
        items = try (container.decodeIfPresent([[String: Int]].self, forKey: .items) ?? []).map { counts in
            try counts.reduce(into: [:]) { items, count in
                guard let uid = UID(string: count.key) else {
                    throw DecodingError.dataCorruptedError(
                        forKey: .items,
                        in: container,
                        debugDescription: "Item has no source: \(count.key)",
                    )
                }
                items[uid] = count.value
            }
        }
        isWeightless = try container.decodeIfPresent(Bool.self, forKey: .isWeightless) ?? false
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(!weights.isEmpty ? weights : nil, forKey: .weights)
        try container.encodeIfPresent(!volumes.isEmpty ? volumes : nil, forKey: .volumes)
        if !items.isEmpty {
            try container.encode(
                items.map { counts in counts.reduce(into: [String: Int]()) { $0[$1.key.string] = $1.value } },
                forKey: .items,
            )
        }
        try container.encodeIfPresent(isWeightless ? true : nil, forKey: .isWeightless)
    }
}
