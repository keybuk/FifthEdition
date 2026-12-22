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
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case let .limit(size):
            try container.encode("maxSize", forKey: .mode)
            try container.encode(size, forKey: .max)
        }
    }
}
