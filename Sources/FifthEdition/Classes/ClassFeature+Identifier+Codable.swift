//
//  ClassFeature+Identifier+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension ClassFeature.Identifier: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case className
        case classSource
        case level
        case source
    }

    public init(from decoder: any Decoder) throws {
        // "Rage|Barbarian|XPHB|1"
        if let string = try? decoder.singleValueContainer().decode(String.self) {
            guard let identifier = Self(string: string) else {
                throw DecodingError.dataCorrupted(.init(
                    codingPath: decoder.codingPath,
                    debugDescription: "Invalid identifier of a class feature: \(string)",
                ))
            }
            self = identifier
            return
        }

        // {"name": "Rage", "className": "Barbarian", "classSource": "XPHB", "level": 1, "source": "XPHB"}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        characterClass = try UID(
            container.decode(String.self, forKey: .className),
            source: container.decode(String.self, forKey: .classSource),
        )
        level = try container.decode(Int.self, forKey: .level)
        source = try container.decode(String.self, forKey: .source)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(string)
    }
}
