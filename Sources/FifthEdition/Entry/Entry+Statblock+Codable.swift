//
//  Entry+Statblock+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.Statblock: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        // {"type": "statblock", "tag": "spell", "name": "Fireball", "source": "XPHB"}
        // {"type": "statblock", "prop": "monsterFluff", "name": "Goblin", "source": "MM"}
        tag = try container.decodeIfPresent(String.self, forKey: .tag)
        prop = try container.decodeIfPresent(String.self, forKey: .prop)
        abbreviation = try container.decodeIfPresent(String.self, forKey: .abbreviation)
        displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
        hash = try container.decodeIfPresent(String.self, forKey: .hash)
        style = try container.decodeIfPresent(String.self, forKey: .style)
        slotSize = try container.decodeIfPresent(String.self, forKey: .slotSize)
        collapsed = try container.decodeIfPresent(Bool.self, forKey: .collapsed)
        pantheon = try container.decodeIfPresent(String.self, forKey: .pantheon)
        set = try container.decodeIfPresent(String.self, forKey: .set)
        shortName = try container.decodeIfPresent(String.self, forKey: .shortName)
        className = try container.decodeIfPresent(String.self, forKey: .className)
        classSource = try container.decodeIfPresent(String.self, forKey: .classSource)
        try decodeCommonProperties(from: container)

        guard entity != nil else {
            throw DecodingError.dataCorruptedError(
                forKey: prop != nil ? .prop : .tag,
                in: container,
                debugDescription: "Unknown content: \(prop ?? tag ?? "none")",
            )
        }
        guard reference != nil else {
            throw DecodingError.dataCorruptedError(
                forKey: .name,
                in: container,
                debugDescription: "Missing name of content",
            )
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encodeIfPresent(tag, forKey: .tag)
        try container.encodeIfPresent(prop, forKey: .prop)
        try container.encodeIfPresent(abbreviation, forKey: .abbreviation)
        try container.encodeIfPresent(displayName, forKey: .displayName)
        try container.encodeIfPresent(hash, forKey: .hash)
        try container.encodeIfPresent(style, forKey: .style)
        try container.encodeIfPresent(slotSize, forKey: .slotSize)
        try container.encodeIfPresent(collapsed, forKey: .collapsed)
        try container.encodeIfPresent(pantheon, forKey: .pantheon)
        try container.encodeIfPresent(set, forKey: .set)
        try container.encodeIfPresent(shortName, forKey: .shortName)
        try container.encodeIfPresent(className, forKey: .className)
        try container.encodeIfPresent(classSource, forKey: .classSource)
        try encodeCommonProperties(to: &container)
    }
}
