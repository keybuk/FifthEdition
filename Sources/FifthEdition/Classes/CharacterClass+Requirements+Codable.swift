//
//  CharacterClass+Requirements+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension CharacterClass.Requirements: Codable {
    enum CodingKeys: String, CodingKey {
        case alternatives = "or"
        case entries
    }

    public init(from decoder: any Decoder) throws {
        // Value is an object, whose keys are the abbreviations of abilities as well as the coding keys.
        let container = try decoder.container(keyedBy: DynamicCodingKey.self)
        for key in container.allKeys {
            switch CodingKeys(stringValue: key.stringValue) {
            // "or": [{"str": 13, "dex": 13}]
            case .alternatives:
                alternatives = try container.decode([[Ability: Int]].self, forKey: key)
            // "entries": ["Must have made a pact with a patron."]
            case .entries:
                entries = try container.decode([Entry].self, forKey: key)
            // "dex": 13
            case nil:
                guard let ability = Ability(abbreviation: key.stringValue) else {
                    throw DecodingError.dataCorruptedError(
                        forKey: key,
                        in: container,
                        debugDescription: "Unknown requirement: \(key.stringValue)",
                    )
                }
                abilities[ability] = try container.decode(Int.self, forKey: key)
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        try abilities.encode(to: encoder)

        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(!alternatives.isEmpty ? alternatives : nil, forKey: .alternatives)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
    }
}
