//
//  ChallengeChange+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension ChallengeChange: Codable {
    enum CodingKeys: String, CodingKey {
        case mode
        case scalar
        case isRoundingDown = "floor"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let mode = try container.decode(String.self, forKey: .mode)
        guard mode == "scalarMultXp" else {
            throw DecodingError.dataCorruptedError(forKey: .mode,
                                                   in: container,
                                                   debugDescription: "Unknown challenge change: \(mode)")
        }

        // {"mode": "scalarMultXp", "scalar": 0.5, "floor": true}
        self = try .multiplyExperiencePoints(
            by: container.decode(Double.self, forKey: .scalar),
            roundingDown: container.decodeIfPresent(Bool.self, forKey: .isRoundingDown) ?? false,
        )
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case let .multiplyExperiencePoints(scalar, isRoundingDown):
            try container.encode("scalarMultXp", forKey: .mode)
            try container.encode(scalar, forKey: .scalar)
            if isRoundingDown {
                try container.encode(true, forKey: .isRoundingDown)
            }
        }
    }
}
