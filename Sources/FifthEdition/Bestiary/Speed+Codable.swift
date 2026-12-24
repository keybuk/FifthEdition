//
//  Speed+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/19/26.
//

extension Speed: Codable {
    enum CodingKeys: String, CodingKey {
        case number
        case condition
    }

    public init(from decoder: any Decoder) throws {
        // Value is true, an integer, or an object.
        if let value = try? decoder.singleValueContainer().decode(Bool.self), value {
            self = .walkingSpeed
        } else if let speed = try? decoder.singleValueContainer().decode(Int.self) {
            self = .speed(speed)
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self = try .speed(container.decode(Int.self, forKey: .number),
                              condition: container.decodeIfPresent(String.self, forKey: .condition))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .speed(speed, nil):
            var container = encoder.singleValueContainer()
            try container.encode(speed)
        case let .speed(speed, condition):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(speed, forKey: .number)
            try container.encodeIfPresent(condition, forKey: .condition)
        case .walkingSpeed:
            var container = encoder.singleValueContainer()
            try container.encode(true)
        }
    }
}
