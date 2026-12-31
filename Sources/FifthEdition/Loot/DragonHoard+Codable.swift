//
//  DragonHoard+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension DragonHoard: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case page
        case coins
        case gemstones = "gems"
        case artObjects
        case magicItems
        case mundaneItems = "dragonMundaneItems"

        /// Added by FifthEdition, and not part of the schema.
        case edition = "_edition"
    }

    /// Keys of the mundane items.
    enum MundaneItemsCodingKeys: String, CodingKey {
        case amount
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        coins = try container.decode([Coin: Dice].self, forKey: .coins)
        gemstones = try container.decode(HoardValuables.self, forKey: .gemstones)
        artObjects = try container.decode(HoardValuables.self, forKey: .artObjects)
        magicItems = try container.decode([HoardMagicItems].self, forKey: .magicItems)

        // {"dragonMundaneItems": {"amount": "1d6"}}
        let mundaneItemsContainer = try container.nestedContainer(
            keyedBy: MundaneItemsCodingKeys.self,
            forKey: .mundaneItems,
        )
        mundaneItems = try mundaneItemsContainer.decode(Dice.self, forKey: .amount)
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encode(coins, forKey: .coins)
        try container.encode(gemstones, forKey: .gemstones)
        try container.encode(artObjects, forKey: .artObjects)
        try container.encode(magicItems, forKey: .magicItems)

        var mundaneItemsContainer = container.nestedContainer(
            keyedBy: MundaneItemsCodingKeys.self,
            forKey: .mundaneItems,
        )
        try mundaneItemsContainer.encode(mundaneItems, forKey: .amount)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
