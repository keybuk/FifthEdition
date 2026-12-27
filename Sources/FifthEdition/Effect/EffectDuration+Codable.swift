//
//  EffectDuration+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

extension EffectDuration: Codable {
    enum CodingKeys: String, CodingKey {
        case type
        case duration
        case isConcentration = "concentration"
        case until = "ends"
        case condition
    }

    enum DurationCodingKeys: String, CodingKey {
        case type
        case amount
        case isUpTo = "upTo"
    }

    /// Duration of an effect.
    enum DurationType: String, Codable {
        /// Effect is instantaneous.
        case instant

        /// Effect lasts for an amount of time.
        case timed

        /// Effect lasts until it is ended in one of the given ways, or forever when there are none.
        case permanent

        /// Effect has a duration described by the spell.
        case special
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        // The type decides which of the other properties give the length.
        switch try container.decode(DurationType.self, forKey: .type) {
        case .instant:
            length = .instant
        case .timed:
            let durationContainer = try container.nestedContainer(keyedBy: DurationCodingKeys.self, forKey: .duration)
            let amount = try durationContainer.decodeIfPresent(Int.self, forKey: .amount) ?? 1
            let isUpTo = try durationContainer.decodeIfPresent(Bool.self, forKey: .isUpTo) ?? false
            guard amount >= 0 else {
                throw DecodingError.dataCorruptedError(
                    forKey: .amount,
                    in: durationContainer,
                    debugDescription: "Invalid amount: \(amount)",
                )
            }
            length = try .timed(
                (isUpTo ? 0 : amount)...amount,
                durationContainer.decode(Unit.self, forKey: .type),
            )
        case .permanent:
            // A permanent effect that can be ended lasts until then.
            // {"type": "permanent"}
            // {"type": "permanent", "ends": ["dispel", "trigger"]}
            let until = try container.decodeIfPresent(Set<Until>.self, forKey: .until) ?? []
            length = if !until.isEmpty { .until(until) } else { .permanent }
        case .special:
            length = .special
        }

        isConcentration = try container.decodeIfPresent(Bool.self, forKey: .isConcentration) ?? false
        condition = try container.decodeIfPresent(String.self, forKey: .condition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        switch length {
        case .instant:
            try container.encode(DurationType.instant, forKey: .type)
        case let .timed(range, unit):
            try container.encode(DurationType.timed, forKey: .type)
            var durationContainer = container.nestedContainer(keyedBy: DurationCodingKeys.self, forKey: .duration)
            try durationContainer.encode(unit, forKey: .type)
            try durationContainer.encode(range.upperBound, forKey: .amount)
            try durationContainer.encodeIfPresent(range.lowerBound < range.upperBound ? true : nil, forKey: .isUpTo)
        case .until, .permanent:
            try container.encode(DurationType.permanent, forKey: .type)
        case .special:
            try container.encode(DurationType.special, forKey: .type)
        }

        try container.encodeIfPresent(isConcentration ? true : nil, forKey: .isConcentration)
        if case let .until(until) = length {
            try container.encodeIfPresent(!until.isEmpty ? until : nil, forKey: .until)
        }
        try container.encodeIfPresent(condition, forKey: .condition)
    }
}

public extension EffectDuration.Unit {
    init(from decoder: any Decoder, configuration _: TagCodingConfiguration) throws {
        let container = try decoder.singleValueContainer()
        let tag = try container.decode(String.self)

        // A unit that has no tag, including one from homebrew, is written as its name.
        self = Self.value(for: tag) ?? Self(rawValue: tag)
    }

    func encode(to encoder: any Encoder, configuration _: TagCodingConfiguration) throws {
        var container = encoder.singleValueContainer()
        try container.encode(Self.tag(for: self) ?? rawValue)
    }
}
