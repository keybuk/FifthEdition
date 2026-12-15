//
//  Creature+Speeds+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

extension Creature.Speeds: Codable {
    enum CodingKeys: String, CodingKey {
        case canHover
        case choose
        case alternate
        case hidden
    }

    /// Value used in place of the object when the speed varies.
    static let variesValue = "Varies"

    enum ChooseCodingKeys: String, CodingKey {
        case from
        case amount
        case note
    }

    public init(from decoder: any Decoder) throws {
        // Value is an integer, the string "Varies", or an object.
        if let value = try? decoder.singleValueContainer().decode(Int.self) {
            speeds[.walk] = [.speed(value)]
        } else if let value = try? decoder.singleValueContainer().decode(String.self) {
            guard value == Self.variesValue else {
                throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath,
                                                        debugDescription: "Unknown speed: \(value)"))
            }
            varies = true
        } else {
            let container = try decoder.container(keyedBy: DynamicCodingKey.self)
            speeds = [:]
            for codingKey in container.allKeys {
                if let movement = Movement(codingKey: codingKey) {
                    try speeds[movement, default: []].insert(container.decode(Speed.self, forKey: codingKey), at: 0)
                } else if codingKey.stringValue == CodingKeys.canHover.stringValue {
                    canHover = try container.decode(Bool.self, forKey: codingKey)
                } else if codingKey.stringValue == CodingKeys.choose.stringValue {
                    let nestedContainer = try container.nestedContainer(
                        keyedBy: ChooseCodingKeys.self,
                        forKey: codingKey,
                    )
                    chooseMovement = try nestedContainer.decode(Set<Movement>.self, forKey: .from)
                    choiceSpeed = try .speed(nestedContainer.decode(Int.self, forKey: .amount),
                                             condition: nestedContainer.decodeIfPresent(String.self, forKey: .note))
                } else if codingKey.stringValue == CodingKeys.alternate.stringValue {
                    for (movement, alternates) in try container.decode([Movement: [Speed]].self, forKey: codingKey) {
                        speeds[movement, default: []].append(contentsOf: alternates)
                    }
                } else if codingKey.stringValue == CodingKeys.hidden.stringValue {
                    hidden = try container.decode(Set<Movement>.self, forKey: codingKey)
                } else {
                    throw DecodingError.dataCorruptedError(forKey: codingKey,
                                                           in: container,
                                                           debugDescription: "Unknown speed: \(codingKey.stringValue)")
                }
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        guard !varies else {
            var container = encoder.singleValueContainer()
            try container.encode(Self.variesValue)
            return
        }

        var container = encoder.container(keyedBy: DynamicCodingKey.self)
        var alternate: [Movement: [Speed]] = [:]
        for (movement, speed) in speeds {
            guard let first = speed.first else { continue }
            try container.encode(first, forKey: DynamicCodingKey(stringValue: movement.codingKey.stringValue))
            if speed.count > 1 {
                alternate[movement, default: []].append(contentsOf: speed.dropFirst())
            }
        }
        try container.encodeIfPresent(
            !alternate.isEmpty ? alternate : nil,
            forKey: DynamicCodingKey(stringValue: CodingKeys.alternate.stringValue),
        )
        try container.encodeIfPresent(
            canHover ? true : nil,
            forKey: DynamicCodingKey(stringValue: CodingKeys.canHover.stringValue),
        )
        try container.encodeIfPresent(
            !hidden.isEmpty ? hidden : nil,
            forKey: DynamicCodingKey(stringValue: CodingKeys.hidden.stringValue),
        )

        if !chooseMovement.isEmpty, case let .speed(speed, note) = choiceSpeed {
            var nestedContainer = container.nestedContainer(
                keyedBy: ChooseCodingKeys.self,
                forKey: DynamicCodingKey(stringValue: CodingKeys.choose.stringValue),
            )
            try nestedContainer.encode(chooseMovement, forKey: .from)
            try nestedContainer.encode(speed, forKey: .amount)
            try nestedContainer.encodeIfPresent(note, forKey: .note)
        }
    }
}
