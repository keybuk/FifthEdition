//
//  Util+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/25.
//
//  Derived from schema/site/util.json
//  Version: 1.17.37

extension Proficiency: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        let value = try container.decode(Int.self)

        switch value {
        case 1: self = .proficient
        case 2: self = .expertise
        default:
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unknown value: \(value)",
            )
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .proficient: try container.encode(1)
        case .expertise: try container.encode(2)
        }
    }
}

extension Speed.Alternate: Codable {
    typealias CodingKeys = EnumCodingKey<Speed.Mode>

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        for key in container.allKeys {
            guard let value = key.value else {
                throw DecodingError.dataCorruptedError(
                    forKey: key,
                    in: container,
                    debugDescription: "Unknown speed: \(key)",
                )
            }
            speeds[value] = try container.decodeIfPresent(Set<Speed.Value>.self, forKey: key)
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        for key in CodingKeys.allCases {
            try container.encodeIfPresent(speeds[key.value!], forKey: key)
        }
    }
}

extension Speed.Value: Codable {
    enum CodingKeys: String, CodingKey {
        case number
        case condition
    }

    public init(from decoder: any Decoder) throws {
        if let value = try? decoder.singleValueContainer().decode(Int.self) {
            self = .speed(value)
        } else if let value = try? decoder.singleValueContainer().decode(Bool.self), value {
            self = .walkingSpeed
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self = try .conditional(
                container.decode(Int.self, forKey: .number),
                condition: container.decode(String.self, forKey: .condition),
            )
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .speed(value):
            var container = encoder.singleValueContainer()
            try container.encode(value)
        case let .conditional(number, condition):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(number, forKey: .number)
            try container.encode(condition, forKey: .condition)
        case .walkingSpeed:
            var container = encoder.singleValueContainer()
            try container.encode(true)
        }
    }
}

extension Speed: Codable {
    enum CodingKeys: String, CodingKey {
        case walk
        case burrow
        case climb
        case fly
        case swim

        case canHover
        case choose
        case alternate
        case hidden
    }

    public init(from decoder: any Decoder) throws {
        if let container = try? decoder.singleValueContainer(),
           let value = try? container.decode(Int.self)
        {
            speeds = [.walk: .speed(value)]
        } else if let container = try? decoder.singleValueContainer(),
                  let value = try? container.decode(String.self),
                  value == "Varies"
        {
            self = .varies
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            for speed in Mode.allCases {
                speeds[speed] = try container.decodeIfPresent(Value.self, forKey: CodingKeys(rawValue: speed.rawValue)!)
            }

            canHover = try container.decodeIfPresent(Bool.self, forKey: .canHover)

            choose = try container.decodeIfPresent(Choice.self, forKey: .choose)
            alternate = try container.decodeIfPresent(Alternate.self, forKey: .alternate)
            hidden = try container.decodeIfPresent(Set<Mode>.self, forKey: .hidden)
        }
    }

    public func encode(to encoder: any Encoder) throws {
        if self == .varies {
            var container = encoder.singleValueContainer()
            try container.encode("Varies")
        } else {
            var container = encoder.container(keyedBy: CodingKeys.self)
            for speed in Mode.allCases {
                try container.encodeIfPresent(speeds[speed], forKey: CodingKeys(rawValue: speed.rawValue)!)
            }

            try container.encodeIfPresent(canHover, forKey: .canHover)

            try container.encodeIfPresent(choose, forKey: .choose)
            try container.encodeIfPresent(alternate, forKey: .alternate)
            try container.encodeIfPresent(hidden, forKey: .hidden)
        }
    }
}
