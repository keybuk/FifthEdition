//
//  BonusChange+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension BonusChange: Codable where Key: CaseIterable & CodingKeyRepresentable & Codable {
    enum CodingKeys: String, CodingKey {
        case mode
        case prop
        case scalar
        case saves
        case skills
    }

    public init(from decoder: any Decoder) throws {
        // The only change written as a string removes every bonus.
        if let value = try? decoder.singleValueContainer().decode(String.self) {
            guard value == "remove" else {
                throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath,
                                                        debugDescription: "Unknown bonus change: \(value)"))
            }
            self = .removeAll
            return
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        let mode = try container.decode(String.self, forKey: .mode)
        switch mode {
        case "scalarAddProp":
            // {"mode": "scalarAddProp", "prop": "*", "scalar": -2}
            let prop = try container.decode(String.self, forKey: .prop)
            let key: Key? = if prop == "*" {
                nil
            } else if let key = Key(codingKey: DynamicCodingKey(prop)) {
                key
            } else {
                throw DecodingError.dataCorruptedError(forKey: .prop,
                                                       in: container,
                                                       debugDescription: "Unknown bonus: \(prop)")
            }
            self = try .add(container.decode(Int.self, forKey: .scalar), to: key)
        case "addSaves", "addSkills":
            // {"mode": "addSkills", "skills": {"perception": 1, "stealth": 2}}
            let codingKey: CodingKeys = mode == "addSaves" ? .saves : .skills
            self = try .addProficiency(container.decode([Key: Proficiency].self, forKey: codingKey))
        case "addAllSaves", "addAllSkills":
            // {"mode": "addAllSkills", "skills": 1}
            let codingKey: CodingKeys = mode == "addAllSaves" ? .saves : .skills
            let proficiency = try container.decode(Proficiency.self, forKey: codingKey)
            self = .addProficiency(Key.allCases.reduce(into: [:]) { $0[$1] = proficiency })
        default:
            throw DecodingError.dataCorruptedError(forKey: .mode,
                                                   in: container,
                                                   debugDescription: "Unknown bonus change: \(mode)")
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .add(bonus, key):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode("scalarAddProp", forKey: .mode)
            try container.encode(key?.codingKey.stringValue ?? "*", forKey: .prop)
            try container.encode(bonus, forKey: .scalar)
        case let .addProficiency(proficiencies):
            // Proficiencies in abilities are in saving throws, and any others are in skills.
            let codingKey: CodingKeys = Key.self == Ability.self ? .saves : .skills
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(codingKey == .saves ? "addSaves" : "addSkills", forKey: .mode)
            try container.encode(proficiencies, forKey: codingKey)
        case .removeAll:
            var container = encoder.singleValueContainer()
            try container.encode("remove")
        }
    }
}
