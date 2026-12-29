//
//  Subclass+Identifier+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension Subclass.Identifier: Codable {
    enum CodingKeys: String, CodingKey {
        case shortName
        case className
        case classSource
        case source
    }

    public init(from decoder: any Decoder) throws {
        // "Berserker|Barbarian|XPHB|XPHB"
        if let string = try? decoder.singleValueContainer().decode(String.self) {
            guard let identifier = Self(string: string) else {
                throw DecodingError.dataCorrupted(.init(
                    codingPath: decoder.codingPath,
                    debugDescription: "Invalid identifier of a subclass: \(string)",
                ))
            }
            self = identifier
            return
        }

        // {"shortName": "Berserker", "className": "Barbarian", "classSource": "XPHB", "source": "XPHB"}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        shortName = try container.decode(String.self, forKey: .shortName)
        characterClass = try UID(
            container.decode(String.self, forKey: .className),
            source: container.decode(String.self, forKey: .classSource),
        )
        source = try container.decode(String.self, forKey: .source)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(string)
    }
}
