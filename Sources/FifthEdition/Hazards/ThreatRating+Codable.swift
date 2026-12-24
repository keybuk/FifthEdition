//
//  ThreatRating+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension ThreatRating: Codable {
    enum CodingKeys: String, CodingKey {
        case level
        case tier
        case threat
    }

    enum LevelCodingKeys: String, CodingKey {
        case min
        case max
    }

    /// Levels of the characters in each tier of play, from the first.
    private static let tiers: [ClosedRange<Int>] = [1...4, 5...10, 11...16, 17...20]

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        threat = try container.decode(Threat.self, forKey: .threat)

        if let tier = try container.decodeIfPresent(Int.self, forKey: .tier) {
            // "tier": 2
            guard Self.tiers.indices.contains(tier - 1) else {
                throw DecodingError.dataCorruptedError(
                    forKey: .tier,
                    in: container,
                    debugDescription: "Unknown tier: \(tier)",
                )
            }
            levels = Self.tiers[tier - 1]
        } else if container.contains(.level) {
            // "level": {"min": 5, "max": 8}
            let levelContainer = try container.nestedContainer(keyedBy: LevelCodingKeys.self, forKey: .level)
            let min = try levelContainer.decode(Int.self, forKey: .min)
            let max = try levelContainer.decode(Int.self, forKey: .max)
            guard min <= max else {
                throw DecodingError.dataCorruptedError(
                    forKey: .level,
                    in: container,
                    debugDescription: "Levels are out of order: \(min) to \(max)",
                )
            }
            levels = min...max
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        if let levels, let tier = Self.tiers.firstIndex(of: levels) {
            try container.encode(tier + 1, forKey: .tier)
        } else if let levels {
            var levelContainer = container.nestedContainer(keyedBy: LevelCodingKeys.self, forKey: .level)
            try levelContainer.encode(levels.lowerBound, forKey: .min)
            try levelContainer.encode(levels.upperBound, forKey: .max)
        }
        try container.encode(threat, forKey: .threat)
    }
}
