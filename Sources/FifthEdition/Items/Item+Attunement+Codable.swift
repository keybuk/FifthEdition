//
//  Item+Attunement+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Item.Attunement: Codable {
    enum CodingKeys: String, CodingKey {
        case requirement = "reqAttune"
        case attuners = "reqAttuneTags"
        case alternative = "reqAttuneAlt"
        case alternativeAttuners = "reqAttuneAltTags"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        requirement = try container.decode(Requirement.self, forKey: .requirement)
        attuners = try container.decodeIfPresent(Set<Attuner>.self, forKey: .attuners) ?? []
        alternative = try container.decodeIfPresent(Requirement.self, forKey: .alternative)
        alternativeAttuners = try container.decodeIfPresent(Set<Attuner>.self, forKey: .alternativeAttuners) ?? []
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(requirement, forKey: .requirement)
        try container.encodeIfPresent(!attuners.isEmpty ? attuners : nil, forKey: .attuners)
        try container.encodeIfPresent(alternative, forKey: .alternative)
        try container.encodeIfPresent(
            !alternativeAttuners.isEmpty ? alternativeAttuners : nil,
            forKey: .alternativeAttuners,
        )
    }
}

extension Item.Attunement.Requirement: Codable {
    public init(from decoder: any Decoder) throws {
        // Value is true, "optional", or a string such as "by a wizard".
        let container = try decoder.singleValueContainer()
        if let isRequired = try? container.decode(Bool.self) {
            guard isRequired else {
                throw DecodingError.dataCorruptedError(in: container, debugDescription: "Attunement is not required")
            }
            self = .anyone
            return
        }

        let string = try container.decode(String.self)
        self = if string == "optional" { .optional } else { .restricted(string) }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .anyone: try container.encode(true)
        case .optional: try container.encode("optional")
        case let .restricted(string): try container.encode(string)
        }
    }
}
