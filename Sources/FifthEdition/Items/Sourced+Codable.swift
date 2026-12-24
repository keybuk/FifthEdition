//
//  Sourced+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Sourced: Codable {
    enum CodingKeys: String, CodingKey {
        case uid
        case note
    }

    public init(from decoder: any Decoder) throws {
        // "V|XPHB", or {"uid": "2H|XPHB", "note": "unless mounted"}
        let string: String
        let codingPath: [any CodingKey]
        if let value = try? decoder.singleValueContainer().decode(String.self) {
            string = value
            codingPath = decoder.codingPath
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            string = try container.decode(String.self, forKey: .uid)
            note = try container.decodeIfPresent(String.self, forKey: .note)
            codingPath = container.codingPath + [CodingKeys.uid]
        }

        // Rules without a source are those of the 2014 Player's Handbook. Homebrew rules are known only by their tag.
        let uid = UID(string: string)
        let tag = uid?.name ?? string
        guard let value = Value.value(for: tag) ?? Value(rawValue: tag) else {
            throw DecodingError.dataCorrupted(.init(
                codingPath: codingPath,
                debugDescription: "Unknown value: \(string)",
            ))
        }
        self.value = value
        source = uid?.source ?? "PHB"
    }

    public func encode(to encoder: any Encoder) throws {
        let string = source != "PHB" ? "\(uid.name)|\(source)" : uid.name
        if let note {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(string, forKey: .uid)
            try container.encode(note, forKey: .note)
        } else {
            var container = encoder.singleValueContainer()
            try container.encode(string)
        }
    }
}
