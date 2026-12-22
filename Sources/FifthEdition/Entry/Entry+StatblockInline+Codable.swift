//
//  Entry+StatblockInline+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.StatblockInline: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        let statblockType = try container.decode(String.self, forKey: .statblockType)
        switch statblockType {
        case "monster":
            // {"type": "statblockInline", "statblockType": "monster", "statblockData": {...}}
            statblock = try .creature(container.decode(Creature.self, forKey: .statblockData))
        default:
            // The statblockData of any other type is ignored.
            statblock = .other(statblockType)
        }
        dependencies = try container.decodeIfPresent([String].self, forKey: .dependencies) ?? []
        style = try container.decodeIfPresent(String.self, forKey: .style)
        collapsed = try container.decodeIfPresent(Bool.self, forKey: .collapsed)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(statblock.statblockType, forKey: .statblockType)
        switch statblock {
        case let .creature(value): try container.encode(value, forKey: .statblockData)
        case .other: break
        }
        try container.encodeIfPresent(!dependencies.isEmpty ? dependencies : nil, forKey: .dependencies)
        try container.encodeIfPresent(style, forKey: .style)
        try container.encodeIfPresent(collapsed, forKey: .collapsed)
    }
}
