//
//  SizeChange+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension SizeChange: Codable {
    enum CodingKeys: String, CodingKey {
        case mode
        case max
    }

    public init(from decoder: any Decoder) throws {
        // The only change written as a string removes the note, which has a key of its own.
        if let value = try? decoder.singleValueContainer().decode(String.self) {
            guard value == "remove" else {
                throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath,
                                                        debugDescription: "Unknown size change: \(value)"))
            }
            self = .removeNote
            return
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        let mode = try container.decode(String.self, forKey: .mode)
        guard mode == "maxSize" else {
            throw DecodingError.dataCorruptedError(forKey: .mode,
                                                   in: container,
                                                   debugDescription: "Unknown size change: \(mode)")
        }

        // {"mode": "maxSize", "max": "L"}
        self = try .limit(to: container.decode(Size.self, forKey: .max))
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .limit(size):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode("maxSize", forKey: .mode)
            try container.encode(size, forKey: .max)
        case .removeNote:
            var container = encoder.singleValueContainer()
            try container.encode("remove")
        }
    }
}
