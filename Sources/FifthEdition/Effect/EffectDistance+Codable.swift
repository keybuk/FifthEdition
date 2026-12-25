//
//  EffectDistance+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

extension EffectDistance: Codable {
    enum CodingKeys: String, CodingKey {
        case type
        case amount
    }

    /// Known distance of an effect.
    enum DistanceType: String, Codable {
        /// Distance in feet.
        case feet

        /// Distance in yards.
        case yards

        /// Distance in miles.
        case miles

        /// Range of "Self", originating from the caster.
        case caster = "self"

        /// Range of "Touch".
        case touch

        /// Anywhere within sight.
        case sight

        /// Anywhere on the same plane of existence.
        case plane

        /// Unlimited distance.
        case unlimited
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        // Only the measured distances have an amount.
        let type = try container.decode(String.self, forKey: .type)
        self = switch DistanceType(rawValue: type) {
        case .feet: try .feet(container.decode(Int.self, forKey: .amount))
        case .yards: try .yards(container.decode(Int.self, forKey: .amount))
        case .miles: try .miles(container.decode(Int.self, forKey: .amount))
        case .caster: .caster
        case .touch: .touch
        case .sight: .sight
        case .plane: .plane
        case .unlimited: .unlimited
        case nil:
            // {"type": "squares", "amount": 10}
            try .custom(container.decodeIfPresent(Int.self, forKey: .amount), unit: type)
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case let .feet(amount):
            try container.encode(DistanceType.feet, forKey: .type)
            try container.encode(amount, forKey: .amount)
        case let .yards(amount):
            try container.encode(DistanceType.yards, forKey: .type)
            try container.encode(amount, forKey: .amount)
        case let .miles(amount):
            try container.encode(DistanceType.miles, forKey: .type)
            try container.encode(amount, forKey: .amount)
        case let .custom(amount, unit):
            try container.encode(unit, forKey: .type)
            try container.encodeIfPresent(amount, forKey: .amount)
        case .caster: try container.encode(DistanceType.caster, forKey: .type)
        case .touch: try container.encode(DistanceType.touch, forKey: .type)
        case .sight: try container.encode(DistanceType.sight, forKey: .type)
        case .plane: try container.encode(DistanceType.plane, forKey: .type)
        case .unlimited: try container.encode(DistanceType.unlimited, forKey: .type)
        }
    }
}
