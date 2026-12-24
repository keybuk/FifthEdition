//
//  StartingEquipment+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension StartingEquipment: Codable {
    enum CodingKeys: String, CodingKey {
        case all = "_"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: DynamicCodingKey.self)
        let key = DynamicCodingKey(CodingKeys.all.stringValue)
        if container.contains(key) {
            // {"_": ["common clothes|phb"]}
            guard container.allKeys.count == 1 else {
                throw DecodingError.dataCorruptedError(
                    forKey: key,
                    in: container,
                    debugDescription: "Equipment is both given and a choice",
                )
            }
            self = try .all(container.decode([Equipment].self, forKey: key))
        } else {
            // {"a": ["book|phb"], "b": [{"special": "prayer wheel"}]}
            self = try .choice(container.allKeys.reduce(into: [:]) { choices, key in
                choices[key.stringValue] = try container.decode([Equipment].self, forKey: key)
            })
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: DynamicCodingKey.self)
        switch self {
        case let .all(equipment):
            try container.encode(equipment, forKey: DynamicCodingKey(CodingKeys.all.stringValue))
        case let .choice(choices):
            for (letter, equipment) in choices {
                try container.encode(equipment, forKey: DynamicCodingKey(letter))
            }
        }
    }
}

extension StartingEquipment.Equipment: Codable {
    enum CodingKeys: String, CodingKey {
        case item
        case equipmentType
        case equipmentTypes
        case value
        case special
        case quantity
        case displayName
        case containedValue = "containsValue"
        case worth = "worthValue"
    }

    public init(from decoder: any Decoder) throws {
        // "common clothes|phb"
        if let string = try? decoder.singleValueContainer().decode(String.self) {
            kind = try .item(UID(equipment: string, codingPath: decoder.codingPath))
            return
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        kind = if let string = try container.decodeIfPresent(String.self, forKey: .item) {
            // {"item": "parchment|xphb", "quantity": 10}
            try .item(UID(equipment: string, codingPath: container.codingPath + [CodingKeys.item]))
        } else if let type = try container.decodeIfPresent(EquipmentType.self, forKey: .equipmentType) {
            // {"equipmentType": "toolArtisan"}
            .anyOf([type])
        } else if let types = try container.decodeIfPresent(Set<EquipmentType>.self, forKey: .equipmentTypes) {
            // {"equipmentTypes": ["toolArtisan", "instrumentMusical"]}
            .anyOf(types)
        } else if let value = try container.decodeIfPresent(Int.self, forKey: .value) {
            // {"value": 5000}
            .coins(value)
        } else {
            // {"special": "sticks of incense", "quantity": 5}
            try .special(container.decode(String.self, forKey: .special))
        }
        quantity = try container.decodeIfPresent(Int.self, forKey: .quantity) ?? 1
        displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
        containedValue = try container.decodeIfPresent(Int.self, forKey: .containedValue)
        worth = try container.decodeIfPresent(Int.self, forKey: .worth)
    }

    public func encode(to encoder: any Encoder) throws {
        // An item with nothing more to say about it is coded as a string.
        if case let .item(uid) = kind, self == Self(.item(uid)) {
            var container = encoder.singleValueContainer()
            try container.encode(uid.string)
            return
        }

        var container = encoder.container(keyedBy: CodingKeys.self)
        switch kind {
        case let .anyOf(types):
            if types.count == 1 {
                try container.encodeIfPresent(types.first, forKey: .equipmentType)
            } else {
                try container.encode(types, forKey: .equipmentTypes)
            }
        case let .coins(value): try container.encode(value, forKey: .value)
        case let .item(uid): try container.encode(uid.string, forKey: .item)
        case let .special(name): try container.encode(name, forKey: .special)
        }
        try container.encodeIfPresent(quantity != 1 ? quantity : nil, forKey: .quantity)
        try container.encodeIfPresent(displayName, forKey: .displayName)
        try container.encodeIfPresent(containedValue, forKey: .containedValue)
        try container.encodeIfPresent(worth, forKey: .worth)
    }
}

private extension UID {
    /// Initialize from the identifier of an item, which is one of the 2014 Player's Handbook when it names no source.
    /// - Parameters:
    ///   - string: Name of the item, and usually its source.
    ///   - codingPath: Path to the string, for errors.
    /// - Throws: `DecodingError` when the string is empty.
    init(equipment string: String, codingPath: [any CodingKey]) throws {
        guard !string.isEmpty else {
            throw DecodingError.dataCorrupted(.init(codingPath: codingPath, debugDescription: "Item has no name"))
        }
        self = UID(string: string) ?? UID(string, source: "PHB")
    }
}
