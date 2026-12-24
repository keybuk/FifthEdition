//
//  AdditionalFeats+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension AdditionalFeats: Codable {
    enum CodingKeys: String, CodingKey {
        case any
        case anyFromCategory
    }

    public init(from decoder: any Decoder) throws {
        // Value is an object, whose other keys are the identifiers of feats.
        let container = try decoder.container(keyedBy: DynamicCodingKey.self)
        for key in container.allKeys {
            switch CodingKeys(stringValue: key.stringValue) {
            // "any": 1
            case .any:
                try choices.insert(Choice(count: container.decode(Int.self, forKey: key)))
            // "anyFromCategory": {"category": ["O"], "count": 1}
            case .anyFromCategory:
                try choices.insert(container.decode(Choice.self, forKey: key))
            // "magic initiate; cleric|xphb": true
            case nil:
                guard let uid = UID(string: key.stringValue) else {
                    throw DecodingError.dataCorruptedError(
                        forKey: key,
                        in: container,
                        debugDescription: "Unknown feat: \(key.stringValue)",
                    )
                }
                if try container.decode(Bool.self, forKey: key) {
                    feats.insert(uid)
                }
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: DynamicCodingKey.self)
        for feat in feats {
            try container.encode(true, forKey: DynamicCodingKey(feat.string))
        }
        for choice in choices {
            if choice.from.isEmpty {
                try container.encode(choice.count, forKey: DynamicCodingKey(CodingKeys.any.stringValue))
            } else {
                try container.encode(choice, forKey: DynamicCodingKey(CodingKeys.anyFromCategory.stringValue))
            }
        }
    }
}

extension AdditionalFeats.Choice: Codable {
    enum CodingKeys: String, CodingKey {
        case from = "category"
        case count
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        from = try container.decode(Set<FeatCategory>.self, forKey: .from, configuration: .tag)
        count = try container.decodeIfPresent(Int.self, forKey: .count) ?? 1
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(from, forKey: .from, configuration: .tag)
        try container.encodeIfPresent(count != 1 ? count : nil, forKey: .count)
    }
}
