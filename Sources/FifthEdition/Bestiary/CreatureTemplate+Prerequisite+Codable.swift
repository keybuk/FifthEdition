//
//  CreatureTemplate+Prerequisite+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension CreatureTemplate.Prerequisite: Codable {
    /// Bounds of a value, either of which may be left out.
    private struct Bounds<Value: Codable>: Codable {
        /// Lowest value.
        var min: Value?

        /// Highest value.
        var max: Value?
    }

    /// Choice of values.
    private struct Choice<Value: Codable & Hashable>: Codable {
        /// Values to choose from.
        var oneOf: Set<Value>
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: DynamicCodingKey.self)
        self.init()
        for key in container.allKeys {
            switch key.stringValue {
            // "size": {"min": "T", "max": "H"}
            case "size":
                let bounds = try container.decode(Bounds<Size>.self, forKey: key)
                size = (bounds.min ?? .tiny)...(bounds.max ?? .gargantuan)
            // "type": {"oneOf": ["beast", "plant"]}
            case "type":
                types = try container.decode(Choice<CreatureType>.self, forKey: key).oneOf
            // "int": {"min": 1, "max": 3}
            default:
                guard let ability = Ability(abbreviation: key.stringValue) else {
                    throw DecodingError.dataCorruptedError(forKey: key,
                                                           in: container,
                                                           debugDescription: "Unknown prerequisite: \(key.stringValue)")
                }
                let bounds = try container.decode(Bounds<Int>.self, forKey: key)
                abilities[ability] = (bounds.min ?? 1)...(bounds.max ?? 30)
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        // The challenge rating is coded by the template.
        var container = encoder.container(keyedBy: DynamicCodingKey.self)
        if let size {
            try container.encode(Bounds(min: size.lowerBound != .tiny ? size.lowerBound : nil,
                                        max: size.upperBound != .gargantuan ? size.upperBound : nil),
                                 forKey: DynamicCodingKey("size"))
        }
        if !types.isEmpty {
            try container.encode(Choice(oneOf: types), forKey: DynamicCodingKey("type"))
        }
        for (ability, range) in abilities {
            try container.encode(Bounds(min: range.lowerBound != 1 ? range.lowerBound : nil,
                                        max: range.upperBound != 30 ? range.upperBound : nil),
                                 forKey: DynamicCodingKey(ability.abbreviation))
        }
    }
}
