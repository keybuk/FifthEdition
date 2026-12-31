//
//  LootTables+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

extension LootTables: Encodable {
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

extension LootTables: DecodableWithConfiguration {
    /// Decodes the container, giving its content the edition of its source.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Edition of each source, for the content that doesn't say which it is for.
    /// - Throws: `DecodingError` when the data is not valid.
    public init(from decoder: any Decoder, configuration: SourceEditions) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        individualTreasures = try container.decodeContents(
            IndividualTreasure.self,
            forKey: .individualTreasures,
            editions: configuration,
        )
        hoards = try container.decodeContents(TreasureHoard.self, forKey: .hoards, editions: configuration)
        gemstones = try container.decodeContents(ValuablesTable.self, forKey: .gemstones, editions: configuration)
        artObjects = try container.decodeContents(ValuablesTable.self, forKey: .artObjects, editions: configuration)
        magicItems = try container.decodeContents(MagicItemTable.self, forKey: .magicItems, editions: configuration)
        dragonMundaneItems = try container.decode([LootItem].self, forKey: .dragonMundaneItems)
        dragonHoards = try container.decodeContentsIfPresent(
            DragonHoard.self,
            forKey: .dragonHoards,
            editions: configuration,
        )
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
