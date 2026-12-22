//
//  HitPointsChange+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension HitPointsChange: Codable {
    enum CodingKeys: String, CodingKey {
        case mode
        case prop
        case scalar
        case isRoundingDown = "floor"
        case prefix
        case suffix
    }

    public init(from decoder: any Decoder) throws {
        // The only change written as a string removes the hit points.
        if let value = try? decoder.singleValueContainer().decode(String.self) {
            guard value == "remove" else {
                throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath,
                                                        debugDescription: "Unknown hit points change: \(value)"))
            }
            self = .removeAll
            return
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        let mode = try container.decode(String.self, forKey: .mode)
        let prop = try container.decode(String.self, forKey: .prop)
        switch (mode, prop) {
        case ("scalarMultProp", "average"):
            // {"mode": "scalarMultProp", "prop": "average", "scalar": 0.5, "floor": true}
            self = try .multiplyAverage(by: container.decode(Double.self, forKey: .scalar),
                                        roundingDown: container
                                            .decodeIfPresent(Bool.self, forKey: .isRoundingDown) ?? false)
        case ("prefixSuffixStringProp", "formula"):
            // {"mode": "prefixSuffixStringProp", "prop": "formula", "prefix": "floor((", "suffix": ") ÷ 2)"}
            self = try .wrapFormula(prefix: container.decodeIfPresent(String.self, forKey: .prefix) ?? "",
                                    suffix: container.decodeIfPresent(String.self, forKey: .suffix) ?? "")
        default:
            throw DecodingError.dataCorruptedError(forKey: .mode,
                                                   in: container,
                                                   debugDescription: "Unknown hit points change: \(mode) of \(prop)")
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .multiplyAverage(scalar, isRoundingDown):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode("scalarMultProp", forKey: .mode)
            try container.encode("average", forKey: .prop)
            try container.encode(scalar, forKey: .scalar)
            if isRoundingDown {
                try container.encode(true, forKey: .isRoundingDown)
            }
        case .removeAll:
            var container = encoder.singleValueContainer()
            try container.encode("remove")
        case let .wrapFormula(prefix, suffix):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode("prefixSuffixStringProp", forKey: .mode)
            try container.encode("formula", forKey: .prop)
            if !prefix.isEmpty {
                try container.encode(prefix, forKey: .prefix)
            }
            if !suffix.isEmpty {
                try container.encode(suffix, forKey: .suffix)
            }
        }
    }
}
