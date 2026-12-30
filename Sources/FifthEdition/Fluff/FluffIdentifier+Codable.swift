//
//  FluffIdentifier+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

extension FluffIdentifier: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case shortName
        case source
        case className
        case classSource
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        // {"name": "Goblin", "source": "MM"}
        // {"name": "Path of the Berserker", "shortName": "Berserker", "source": "XPHB", "className": "Barbarian",
        //  "classSource": "XPHB"}
        name = try container.decodeIfPresent(String.self, forKey: .shortName)
            ?? container.decode(String.self, forKey: .name)
        parent = if let className = try container.decodeIfPresent(String.self, forKey: .className) {
            try UID(className, source: container.decode(String.self, forKey: .classSource))
        } else {
            nil
        }
        source = try container.decode(String.self, forKey: .source)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: parent == nil ? .name : .shortName)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(parent?.name, forKey: .className)
        try container.encodeIfPresent(parent?.source, forKey: .classSource)
    }
}
