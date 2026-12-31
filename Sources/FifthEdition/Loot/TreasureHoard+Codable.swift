//
//  TreasureHoard+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension TreasureHoard: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case page
        case minimumChallengeRating = "crMin"
        case maximumChallengeRating = "crMax"
        case coins
        case rows = "table"

        /// Added by FifthEdition, and not part of the schema.
        case edition = "_edition"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        challengeRatings = try container.decodeChallengeRatings(
            from: .minimumChallengeRating,
            to: .maximumChallengeRating,
        )
        coins = try container.decode([Coin: Dice].self, forKey: .coins)
        rows = try container.decode([Row].self, forKey: .rows)
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeChallengeRatings(
            challengeRatings,
            from: .minimumChallengeRating,
            to: .maximumChallengeRating,
        )
        try container.encode(coins, forKey: .coins)
        try container.encode(rows, forKey: .rows)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}

extension TreasureHoard.Row: Codable {
    enum CodingKeys: String, CodingKey {
        case min
        case max
        case gemstones = "gems"
        case artObjects
        case magicItems
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        rolls = try container.decodeRange(from: .min, to: .max)
        gemstones = try container.decodeIfPresent(HoardValuables.self, forKey: .gemstones)
        artObjects = try container.decodeIfPresent(HoardValuables.self, forKey: .artObjects)
        magicItems = try container.decodeIfPresent([HoardMagicItems].self, forKey: .magicItems) ?? []
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeRange(rolls, from: .min, to: .max)
        try container.encodeIfPresent(gemstones, forKey: .gemstones)
        try container.encodeIfPresent(artObjects, forKey: .artObjects)
        try container.encodeIfPresent(!magicItems.isEmpty ? magicItems : nil, forKey: .magicItems)
    }
}
