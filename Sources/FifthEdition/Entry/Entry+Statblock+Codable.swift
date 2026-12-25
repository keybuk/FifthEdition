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
        if let tag = try container.decodeIfPresent(String.self, forKey: .tag) {
            guard let entity = Entity(statblockTag: tag) else {
                throw DecodingError.dataCorruptedError(
                    forKey: .tag,
                    in: container,
                    debugDescription: "Unknown content: \(tag)",
                )
            }
            self.tag = entity
        }
        if let prop = try container.decodeIfPresent(String.self, forKey: .prop) {
            guard let entity = Entity(option: prop) else {
                throw DecodingError.dataCorruptedError(
                    forKey: .prop,
                    in: container,
                    debugDescription: "Unknown content: \(prop)",
                )
            }
            self.prop = entity
        }
        abbreviation = try container.decodeIfPresent(String.self, forKey: .abbreviation)
        displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
        hash = try container.decodeIfPresent(String.self, forKey: .hash)
        style = try container.decodeIfPresent(Style.self, forKey: .style)
        slotSize = try container.decodeIfPresent(SlotSize.self, forKey: .slotSize)
        collapsed = try container.decodeIfPresent(Bool.self, forKey: .collapsed)
        pantheon = try container.decodeIfPresent(String.self, forKey: .pantheon)
        set = try container.decodeIfPresent(String.self, forKey: .set)
        shortName = try container.decodeIfPresent(String.self, forKey: .shortName)
        className = try container.decodeIfPresent(String.self, forKey: .className)
        classSource = try container.decodeIfPresent(String.self, forKey: .classSource)
        try decodeCommonProperties(from: container)

        guard entity != nil else {
            throw DecodingError.dataCorruptedError(
                forKey: .tag,
                in: container,
                debugDescription: "Missing kind of content",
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
        if let tag {
            guard let statblockTag = tag.statblockTag else {
                let context = EncodingError.Context(codingPath: container.codingPath + [Entry.CodingKeys.tag],
                                                    debugDescription: "No tag for content: \(tag.rawValue)")
                throw EncodingError.invalidValue(tag, context)
            }
            try container.encode(statblockTag, forKey: .tag)
        }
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

private extension Entity {
    /// Creates the entity that the tag of a statblock refers to.
    /// - Parameter tag: Name of the tag.
    /// - Returns: `nil` if `tag` is not such a tag.
    init?(statblockTag tag: String) {
        switch tag {
        // Content that takes more than a name and source to identify.
        case "card", "class", "classFeature", "deity", "subclass", "subclassFeature", "subclassFluff":
            self.init(option: tag)
        // "spell", or "creature" for a monster.
        default:
            self.init(markupTag: tag)
        }
    }

    /// Name of the tag that a statblock refers to the entity with, or `nil` when there is no such tag.
    var statblockTag: String? {
        switch self {
        case .card, .class, .classFeature, .deity, .subclass, .subclassFeature, .subclassFluff: rawValue
        default: markupTag
        }
    }
}
