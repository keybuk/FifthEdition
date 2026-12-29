//
//  SubclassFeature+Identifier+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension SubclassFeature.Identifier: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case className
        case classSource
        case subclassShortName
        case subclassSource
        case level
        case source
    }

    public init(from decoder: any Decoder) throws {
        // "Frenzy|Barbarian|XPHB|Berserker|XPHB|3"
        if let string = try? decoder.singleValueContainer().decode(String.self) {
            guard let identifier = Self(string: string) else {
                throw DecodingError.dataCorrupted(.init(
                    codingPath: decoder.codingPath,
                    debugDescription: "Invalid identifier of a subclass feature: \(string)",
                ))
            }
            self = identifier
            return
        }

        // {"name": "Frenzy", "className": "Barbarian", "classSource": "XPHB", "subclassShortName": "Berserker",
        //  "subclassSource": "XPHB", "level": 3, "source": "XPHB"}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        subclass = try Subclass.Identifier(
            container.decode(String.self, forKey: .subclassShortName),
            characterClass: UID(
                container.decode(String.self, forKey: .className),
                source: container.decode(String.self, forKey: .classSource),
            ),
            source: container.decode(String.self, forKey: .subclassSource),
        )
        level = try container.decode(Int.self, forKey: .level)
        source = try container.decode(String.self, forKey: .source)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(string)
    }
}
