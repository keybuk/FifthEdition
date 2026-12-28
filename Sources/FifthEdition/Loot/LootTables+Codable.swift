//
//  LootTables+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension LootTables: Codable {
    enum CodingKeys: String, CodingKey {
        case individualTreasures = "individual"
        case hoards = "hoard"
        case gemstones = "gems"
        case artObjects
        case magicItems
        case dragonMundaneItems
        case dragonHoards = "dragon"
        case meta = "_meta"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        individualTreasures = try container.decode([IndividualTreasure].self, forKey: .individualTreasures)
        hoards = try container.decode([TreasureHoard].self, forKey: .hoards)
        gemstones = try container.decode([ValuablesTable].self, forKey: .gemstones)
        artObjects = try container.decode([ValuablesTable].self, forKey: .artObjects)
        magicItems = try container.decode([MagicItemTable].self, forKey: .magicItems)
        dragonMundaneItems = try container.decode([LootItem].self, forKey: .dragonMundaneItems)
        dragonHoards = try container.decodeIfPresent([DragonHoard].self, forKey: .dragonHoards) ?? []
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(individualTreasures, forKey: .individualTreasures)
        try container.encode(hoards, forKey: .hoards)
        try container.encode(gemstones, forKey: .gemstones)
        try container.encode(artObjects, forKey: .artObjects)
        try container.encode(magicItems, forKey: .magicItems)
        try container.encode(dragonMundaneItems, forKey: .dragonMundaneItems)
        try container.encodeIfPresent(!dragonHoards.isEmpty ? dragonHoards : nil, forKey: .dragonHoards)
        try container.encodeIfPresent(meta, forKey: .meta)
    }
}
