//
//  FeatureProgression+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension FeatureProgression: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case featureType
        case category
        case gains = "progression"
        case required

        /// Key that the types are coded with, which depends on what they are types of.
        static var types: Self {
            if FeatureType.self == FeatCategory.self { .category } else { .featureType }
        }
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        types = try container.decode(Set<FeatureType>.self, forKey: .types, configuration: .tag)
        gains = try container.decode(Gains.self, forKey: .gains)
        if container.contains(.required) {
            let required = if (try? container.nestedUnkeyedContainer(forKey: .required)) != nil {
                // [[], [], ["Elemental Attunement|PHB"], ...], with an array for each level.
                try Dictionary(uniqueKeysWithValues: zip(1..., container.decode(
                    [Set<UID>].self,
                    forKey: .required,
                    configuration: .defaultSource("PHB"),
                )))
            } else {
                // {"3": ["Elemental Attunement|PHB"]}
                try container.decode([Int: Set<UID>].self, forKey: .required)
            }
            self.required = required.filter { !$0.value.isEmpty }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(types, forKey: .types, configuration: .tag)
        try container.encode(gains, forKey: .gains)
        try container.encodeIfPresent(!required.isEmpty ? required : nil, forKey: .required)
    }
}

extension FeatureProgression.Gains: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let total = try? container.decode([Int].self) {
            // [0, 2, 2, 2, 3, ...], with a number for each level.
            self = .total(total)
            return
        }

        let gains = try container.decode([String: Int].self)
        if let count = gains["*"], gains.count == 1 {
            // {"*": 2}
            self = .immediately(count)
        } else {
            // {"3": 2, "7": 1}
            self = try .atLevels(gains.reduce(into: [:]) { levels, gain in
                guard let level = Int(gain.key) else {
                    throw DecodingError.dataCorruptedError(
                        in: container,
                        debugDescription: "Invalid level: \(gain.key)",
                    )
                }
                levels[level] = gain.value
            })
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case let .atLevels(levels):
            try container.encode(levels.reduce(into: [:]) { $0[String($1.key)] = $1.value })
        case let .immediately(count):
            try container.encode(["*": count])
        case let .total(total):
            try container.encode(total)
        }
    }
}
