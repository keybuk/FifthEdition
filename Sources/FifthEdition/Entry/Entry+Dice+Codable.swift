//
//  Entry+Dice+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.Dice: Codable {
    fileprivate enum RollCodingKeys: String, CodingKey {
        case number
        case faces
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        if container.contains(.toRoll) {
            var rollsContainer = try container.nestedUnkeyedContainer(forKey: .toRoll)
            toRoll = try FifthEdition.Dice(fromRolls: &rollsContainer)
        }
        rollable = try container.decodeIfPresent(Bool.self, forKey: .rollable)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        if let toRoll {
            var rollsContainer = container.nestedUnkeyedContainer(forKey: .toRoll)
            try toRoll.encodeRolls(to: &rollsContainer)
        }
        try container.encodeIfPresent(rollable, forKey: .rollable)
        try encodeCommonProperties(to: &container)
    }
}

private extension Dice {
    /// Initialize by adding together the rolls of a dice entry.
    /// - Parameter container: Container of the rolls.
    /// - Returns: `nil` when there are no rolls.
    /// - Throws: `DecodingError` when a roll is not valid.
    init?(fromRolls container: inout any UnkeyedDecodingContainer) throws {
        var dice: Self?
        while !container.isAtEnd {
            // {"number": 2, "faces": 6}. The schema also has "modifier" and "hideModifier", and warns they are unused.
            let rollContainer = try container.nestedContainer(keyedBy: Entry.Dice.RollCodingKeys.self)
            let faces = try rollContainer.decode(Int.self, forKey: .faces)
            guard let die = Die(sides: faces) else {
                throw DecodingError.dataCorruptedError(
                    forKey: .faces,
                    in: rollContainer,
                    debugDescription: "Invalid number of faces: \(faces)",
                )
            }
            let roll = try Self(die, count: rollContainer.decode(Int.self, forKey: .number))
            dice = if let dice { dice + roll } else { roll }
        }
        guard let dice else { return nil }
        self = dice
    }

    /// Encodes the notation as the rolls of a dice entry.
    /// - Parameter container: Container of the rolls.
    /// - Throws: `EncodingError` when the notation is not dice, or dice added together.
    func encodeRolls(to container: inout any UnkeyedEncodingContainer) throws {
        switch self {
        case let .dice(die, .fixed(count), nil) where Int(exactly: count) != nil:
            var rollContainer = container.nestedContainer(keyedBy: Entry.Dice.RollCodingKeys.self)
            try rollContainer.encode(Int(count), forKey: .number)
            try rollContainer.encode(die.sides, forKey: .faces)
        case let .operation(.add, lhs, rhs):
            try lhs.encodeRolls(to: &container)
            try rhs.encodeRolls(to: &container)
        default:
            throw EncodingError.invalidValue(self, .init(
                codingPath: container.codingPath,
                debugDescription: "Dice entry can only be dice added together",
            ))
        }
    }
}
