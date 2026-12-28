//
//  EncounterTable+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension EncounterTable: Codable {
    enum CodingKeys: String, CodingKey {
        case caption
        case captionPrefix
        case captionSuffix
        case page
        case minimumLevel = "minlvl"
        case maximumLevel = "maxlvl"
        case dice = "diceExpression"
        case hasAttitudes = "rollAttitude"
        case rows = "table"
        case footnotes
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        caption = try container.decodeIfPresent(String.self, forKey: .caption)
        captionPrefix = try container.decodeIfPresent(String.self, forKey: .captionPrefix)
        captionSuffix = try container.decodeIfPresent(String.self, forKey: .captionSuffix)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        if container.contains(.minimumLevel) || container.contains(.maximumLevel) {
            // "minlvl": 1, "maxlvl": 4
            levels = try container.decodeRange(from: .minimumLevel, to: .maximumLevel)
        }
        dice = try container.decodeIfPresent(Dice.self, forKey: .dice)
        hasAttitudes = try container.decodeIfPresent(Bool.self, forKey: .hasAttitudes) ?? false
        rows = try container.decode([Row].self, forKey: .rows)
        footnotes = try container.decodeIfPresent([Entry].self, forKey: .footnotes) ?? []
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(caption, forKey: .caption)
        try container.encodeIfPresent(captionPrefix, forKey: .captionPrefix)
        try container.encodeIfPresent(captionSuffix, forKey: .captionSuffix)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(levels?.lowerBound, forKey: .minimumLevel)
        try container.encodeIfPresent(levels?.upperBound, forKey: .maximumLevel)
        try container.encodeIfPresent(dice, forKey: .dice)
        try container.encodeIfPresent(hasAttitudes ? true : nil, forKey: .hasAttitudes)
        try container.encode(rows, forKey: .rows)
        try container.encodeIfPresent(!footnotes.isEmpty ? footnotes : nil, forKey: .footnotes)
    }
}

extension EncounterTable.Row: Codable {
    enum CodingKeys: String, CodingKey {
        case min
        case max
        case encounter = "result"
        case attitude = "resultAttitude"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        rolls = try container.decodeRolls(from: .min, to: .max)
        encounter = try container.decode(Entry.self, forKey: .encounter)
        attitude = try container.decodeIfPresent(Entry.self, forKey: .attitude)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeRolls(rolls, from: .min, to: .max)
        try container.encode(encounter, forKey: .encounter)
        try container.encodeIfPresent(attitude, forKey: .attitude)
    }
}
