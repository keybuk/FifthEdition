//
//  Spell+Component+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

extension Spell.Component.Material: Codable {
    enum CodingKeys: String, CodingKey {
        case text
        case cost
        case consumed = "consume"
    }

    public init(from decoder: any Decoder) throws {
        // Value is true, a string describing the component, or an object when it has a cost or is consumed.
        if let value = try? decoder.singleValueContainer().decode(String.self) {
            text = value
            cost = nil
            consumed = .never
        } else if let value = try? decoder.singleValueContainer().decode(Bool.self) {
            guard value else {
                throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath,
                                                        debugDescription: "Material component cannot be false"))
            }
            text = ""
            cost = nil
            consumed = .never
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            text = try container.decode(String.self, forKey: .text)
            cost = try container.decodeIfPresent(Int.self, forKey: .cost)
            consumed = try container.decodeIfPresent(Consumed.self, forKey: .consumed) ?? .never
        }
    }

    public func encode(to encoder: any Encoder) throws {
        if cost == nil, consumed == .never {
            var container = encoder.singleValueContainer()
            if text.isEmpty {
                try container.encode(true)
            } else {
                try container.encode(text)
            }
            return
        }

        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(text, forKey: .text)
        try container.encodeIfPresent(cost, forKey: .cost)
        try container.encodeIfPresent(consumed != .never ? consumed : nil, forKey: .consumed)
    }
}

extension Spell.Component.Material.Consumed: Codable {
    /// Value of the `consume` key for a material that is consumed only sometimes.
    static let optionallyValue = "optional"

    public init(from decoder: any Decoder) throws {
        // Value is a boolean, or the string "optional".
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(Bool.self) {
            self = if value { .always } else { .never }
        } else {
            let value = try container.decode(String.self)
            guard value == Self.optionallyValue else {
                throw DecodingError.dataCorruptedError(
                    in: container,
                    debugDescription: "Unknown consume value: \(value)",
                )
            }
            self = .optionally
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .never: try container.encode(false)
        case .optionally: try container.encode(Self.optionallyValue)
        case .always: try container.encode(true)
        }
    }
}
