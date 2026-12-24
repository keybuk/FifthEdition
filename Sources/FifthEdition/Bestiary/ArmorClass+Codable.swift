//
//  ArmorClass+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/19/26.
//

extension ArmorClass: Codable {
    enum CodingKeys: String, CodingKey {
        case ac
        case from
        case condition
        case inParens = "braces"
        case special
    }

    public init(from decoder: any Decoder) throws {
        // Value is an integer, or an object, or a special object.
        if let ac = try? decoder.singleValueContainer().decode(Int.self) {
            self = .ac(ac)
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            if let special = try container.decodeIfPresent(String.self, forKey: .special) {
                self = .special(special)
            } else {
                self = try .ac(container.decode(Int.self, forKey: .ac),
                               from: container.decodeIfPresent([String].self, forKey: .from),
                               condition: container.decodeIfPresent(String.self, forKey: .condition),
                               inParens: container.decodeIfPresent(Bool.self, forKey: .inParens) ?? false)
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .ac(ac, nil, nil, false):
            var container = encoder.singleValueContainer()
            try container.encode(ac)
        case let .ac(ac, from, condition, inParens):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(ac, forKey: .ac)
            try container.encodeIfPresent(from, forKey: .from)
            try container.encodeIfPresent(condition, forKey: .condition)
            try container.encodeIfPresent(inParens ? true : nil, forKey: .inParens)
        case let .special(special):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(special, forKey: .special)
        }
    }
}
