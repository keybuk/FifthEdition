//
//  MagicVariant+Requirement+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension MagicVariant.Requirement: Codable {
    enum CodingKeys: String, CodingKey, CaseIterable {
        case names = "name"
        case source
        case type
        case weaponCategory
        case properties = "property"
        case damageType = "dmgType"
        case focusType = "scfType"
        case customProperties
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        // {"name": "Longsword"} or {"name": ["Longsword", "Shortsword"]}
        names = try container.decodeOneOrMany(forKey: .names)
        source = try container.decodeIfPresent(String.self, forKey: .source)
        type = try container.decodeIfPresent(Sourced<ItemType>.self, forKey: .type)
        weaponCategory = try container.decodeIfPresent(WeaponCategory.self, forKey: .weaponCategory)
        properties = try container.decodeOneOrMany(forKey: .properties)
        damageType = try container.decodeIfPresent(Damage.self, forKey: .damageType, configuration: .tag)
        focusType = try container.decodeIfPresent(Item.FocusType.self, forKey: .focusType)
        customProperties = try container.decodeIfPresent(
            [String: CustomProperty].self,
            forKey: .customProperties,
        ) ?? [:]

        // {"sword": true}
        //
        // A requirement that isn't known has to throw, because an item that doesn't meet it would get the magic.
        let kindsContainer = try decoder.container(keyedBy: DynamicCodingKey.self)
        for key in kindsContainer.allKeys where CodingKeys(stringValue: key.stringValue) == nil {
            guard let kind = Item.Kind(rawValue: key.stringValue),
                  try kindsContainer.decode(Bool.self, forKey: key)
            else {
                throw DecodingError.dataCorruptedError(
                    forKey: key,
                    in: kindsContainer,
                    debugDescription: "Unknown requirement: \(key.stringValue)",
                )
            }
            kinds.insert(kind)
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeOneOrMany(names, forKey: .names)
        try container.encodeIfPresent(source, forKey: .source)
        try container.encodeIfPresent(type, forKey: .type)
        try container.encodeIfPresent(weaponCategory, forKey: .weaponCategory)
        try container.encodeOneOrMany(properties, forKey: .properties)
        try container.encodeIfPresent(damageType, forKey: .damageType, configuration: .tag)
        try container.encodeIfPresent(focusType, forKey: .focusType)
        if !customProperties.isEmpty {
            // Exclusions are encoded together, so add to those of the ones before.
            var customContainer = container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: .customProperties)
            for (name, value) in customProperties {
                try customContainer.encode(value, forKey: DynamicCodingKey(name))
            }
        }

        var kindsContainer = encoder.container(keyedBy: DynamicCodingKey.self)
        for kind in kinds {
            try kindsContainer.encode(true, forKey: DynamicCodingKey(kind.rawValue))
        }
    }
}

private extension KeyedDecodingContainer {
    /// Decodes a set that is written as its element when it has only one.
    /// - Parameter key: Key of the set.
    /// - Returns: The set, which is empty when the key is missing.
    /// - Throws: `DecodingError` when an element is not valid.
    func decodeOneOrMany<Element: Decodable>(forKey key: Key) throws -> Set<Element> {
        if !contains(key) {
            []
        } else if (try? nestedUnkeyedContainer(forKey: key)) != nil {
            try decode(Set<Element>.self, forKey: key)
        } else {
            try [decode(Element.self, forKey: key)]
        }
    }
}

private extension KeyedEncodingContainer {
    /// Encodes a set as its element when it has only one, and as nothing when it has none.
    /// - Parameters:
    ///   - elements: Set to encode.
    ///   - key: Key of the set.
    /// - Throws: `EncodingError` when an element can't be encoded.
    mutating func encodeOneOrMany(_ elements: Set<some Comparable & Encodable>, forKey key: Key) throws {
        if elements.count > 1 {
            try encode(elements.sorted(), forKey: key)
        } else {
            try encodeIfPresent(elements.first, forKey: key)
        }
    }
}
