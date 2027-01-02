//
//  SpellSources+SpellSpecies+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

extension SpellSources.SpellSpecies: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case baseName
        case baseSource
    }

    public init(from decoder: any Decoder) throws {
        // {"name": "Elf (High)", "source": "PHB", "baseName": "Elf", "baseSource": "PHB"}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        base = if let baseName = try container.decodeIfPresent(String.self, forKey: .baseName) {
            try UID(baseName, source: container.decode(String.self, forKey: .baseSource))
        } else {
            nil
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(base?.name, forKey: .baseName)
        try container.encodeIfPresent(base?.source, forKey: .baseSource)
    }
}
